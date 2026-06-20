import discord
from discord.ext import commands
import asyncio
import os

BOT_TOKEN = os.getenv("BOT_TOKEN")

intents = discord.Intents.all()
bot = commands.Bot(command_prefix="!", intents=intents)

@bot.event
async def on_ready():
    print(f"جاهز {bot.user}")

@bot.command()
@commands.is_owner()
async def copy(ctx, source_id: int, target_id: int):
    source = bot.get_guild(source_id)
    target = bot.get_guild(target_id)
    if not source or not target:
        return await ctx.send("ما قدرت أشوف أحد السيرفرين.")
    await ctx.send("جاري النسخ...")
    role_map = {}
    for role in reversed(source.roles):
        if role.is_default():
            role_map[role] = target.default_role
            continue
        new_role = await target.create_role(
            name=role.name,
            color=role.color,
            hoist=role.hoist,
            mentionable=role.mentionable,
            permissions=role.permissions
        )
        role_map[role] = new_role
        await asyncio.sleep(0.5)
    for category in source.categories:
        overwrites = {}
        for obj, perms in category.overwrites.items():
            if obj in role_map:
                overwrites[role_map[obj]] = perms
        new_cat = await target.create_category(
            name=category.name,
            overwrites=overwrites
        )
        await asyncio.sleep(0.5)
        for channel in category.channels:
            ch_overwrites = {}
            for obj, perms in channel.overwrites.items():
                if obj in role_map:
                    ch_overwrites[role_map[obj]] = perms
            if isinstance(channel, discord.TextChannel):
                await new_cat.create_text_channel(
                    name=channel.name,
                    topic=channel.topic,
                    overwrites=ch_overwrites
                )
            elif isinstance(channel, discord.VoiceChannel):
                await new_cat.create_voice_channel(
                    name=channel.name,
                    overwrites=ch_overwrites
                )
            await asyncio.sleep(0.5)
    await ctx.send("تم نسخ السيرفر ✅")

bot.run(BOT_TOKEN)
