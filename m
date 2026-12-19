Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797663943;
	b=C4v+3hAP628adkw8OrgQ/vm4KfkbJslI+XInIxA2X/PFZ7ztNsutgLqmULDmviDdN5Ak
	 mq8DXXKqSbAr5xIW4f9FSYQFuLo0MuLuWARRjy4lRMmBGT/ZuGvvN0WusDG5bI4W6hlQG
	 pc/Kwiq5r4VcR2iDZYyffcCAb2H0HpicEIDqDsrWSVzPZrl+ej9hXm1gE1QcesEaiWkIY
	 DbKgR2oQ+ti5Vx0ejBzfjqYhxuuDfkZsv8TK/eiCOvPXl8pSjhJWAmOGqhPqD4p0+YQNJ
	 TmtLeE5VbY35XJfB5SYjMWFcQ+/ppJEkkeVLoFVFA1seNsc+J4SoA9FMETFWGJi8iyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663943;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fAIzE26WLNAUzH+iDj8l1ao9vNiSrEUqLA+Ik/+4DjA=;
	b=ThioCLDH/6bHutakCVIcO4c+TkuTKREZDkHjVvX7vTVJ8omdUaVBj1k5R8fPjXQ5qJqy
	 rEravx+Tto1YRBNwAftGbVg1xJVnZgZVbmwfHH6NVgQnAsE8B2ocF+kiW378qoYwt1jO8
	 63j4kiKca0C2ZrcJf/JZyu0JC+M32NKQPNtQ48Tap+zz2rEGIWxaL/EcmIUtJQ5rAx+Nb
	 u7WndwFwZ8GhTDdyb5MxtrRAPCh3/NPNHBrSJg3WHYG1NlH8uE/Ef3/nEtw/zV52P6JJn
	 X1IVrF+273aBXH0WpxMPfzLD0jo02nwdz2gZNBrA5UaXEflzdntmlskVEV+RLst+ZSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dkhxB1Q+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3310A606A32D
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 07:05:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3310A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dkhxB1Q+
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a18d15c4cso4256268eec.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 23:05:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797663942; cv=none;
        d=google.com; s=arc-20260327;
        b=NhFZdvW3Ls5hqNfY6XtJ99yoJO75X8XdXoJsL2PpYqwZGr7iDLqyE/ClxmAoI/2+/M
         F4E0JKKlLLpeQP4KYyss5JLpaBzVziUV33mmT9D7DjZy9Wxy0CRAeaxieDcnCfc6HlHf
         Mn8poueWB8/MJVvGOhH+tx7RDHtQAvG4B9DBUewF/dIb5SQYxWBAj4X0+ySDXLiNMYeE
         EGS0AJf6bwPKAfIIYLANbnV6jWK6wdqVrD5ITAqbtZ3oD+IH0otiOQ8pe6ieDD3pdyrs
         /yCvmOOSvr0Oz9jKOxocaDZ9vStQECcsy1ZCDefB8m6yTVaTEWvW8o3w7IKJFntpUOsO
         i/3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fAIzE26WLNAUzH+iDj8l1ao9vNiSrEUqLA+Ik/+4DjA=;
        fh=OfkkU396DNcr+YagpyfPMYtwPSAbcMdqvJGM2AFQEyA=;
        b=AphSmqE3w/aousJXdntAuAornTS3PVGO3cpoVAB70RXyCyGA4EeNJrzJsX1QEqMs2c
         TqbiOlRMo6T4lybvvHlDn+zQ6c1JTjAXWgEwnCLs8lb1jPLKEtg3V3xa6IawGeo6JaWq
         Kzzup5CjVS/1C961VAvAxyII7Pdl8G1UjJeiVicQa30GUpdWAWXPRakZoBbuj0ig5iaB
         6pjsy8/KHovzGsDGyQgssAhTiAcRNWODB9+CandJs5ZXl1JDSxO/Pb/kFM5GwQXr5Zha
         g5jnbHhJtPJI1ydiSYClZYyHv9GG/iiDNLBmMIjLLwOXXoNHB6fqrluNqZrgfsFDXjMR
         RthA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797663942; x=1798268742; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fAIzE26WLNAUzH+iDj8l1ao9vNiSrEUqLA+Ik/+4DjA=;
        b=dkhxB1Q+yNIybElZ3lrEhUkVeW1/+old8QVxA481fjkkIV1CJEFUZPpTQGbPexiU3c
         aUysnwM6iLI++uDwNDJ6X+hGJWtIDLWOaAEpwTmXovB/1Fx3mt0nLXWOdJ0ogSnstTSP
         kFfxlC6//0qczCIKovuwV6ZeZJsT+ayzTFQ8vkPyzQ2kULgBlp1CehBgFNE96KuDaWPF
         rqi29X84OMNtB9tuDJZr24NUWS2/LYNxvyU6QKNSUBpfaoMgVtct8WnEfLM82RmFsabJ
         hvao4PjtTOSg1hl6qXWp9ODsQ9baSBAvgIExovu9YPmq8O63KTjIBDg4hLhj1crkfeB7
         N83Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663942; x=1798268742;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fAIzE26WLNAUzH+iDj8l1ao9vNiSrEUqLA+Ik/+4DjA=;
        b=j2pRNuxzL8TZo4A+BtuzjneWZ0t1K7QU3ZWUF3/+yy+KtY17EIt2m6kNTZ06GDfkqM
         IkTCFmuyHexectZxVv5UmpUy1D+ELVlGcwotWa/Di0jUi56qTauq51/OX5B4CjjVxTr8
         W2X+Z+u+EPP/3aqNEc60KMR0FvrlKwpj5eUE+fEht/AqKz2uWGlbJezuCXU+x7+lu1al
         TR+vPFn5FSf0FFQVyb/gUunV+PyQFuDZkF69nhYeyI6EQzCXsusqISjcglZSj4Ixk47t
         311NlbzyC/Rv8Hyr6o7JjlYFHpQq6I674v7DZbQHJhi16xrUovNNVY2zSF1HlP3cugYw
         sc3A==
X-Forwarded-Encrypted: i=1; AL+hErHJ2fTmJrIJ6ZTBjelUHowuiAmwUXXAwMXOABqkve/sxYkOwFQ+yQ4lo/ckD+yzLUqVYR+Ybu8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/J//+Sw1oXzC0WOQECj5aZnddidEJwP7+OEN/3m3mZCgLJUpk
	kzr/FpTR9mP1GpgQmYLjUQCoTYw29k1AOGdKFC9KRXHRS9T4YFKdrNWepTcvEzQnwxHpALQqAC9
	WBRsVJ5UmoZEHGzJrOrWbbOgKY5QTgko=
X-Gm-Gg: AZFdTZdi+HUYJ6vTz1X1nDd+gvJIfs3HSxXa15AARg8tkV5UKhZNloP2xJu3qxjkXm/
	M8ijJ5Tro/L0aFsoTZzkiGa2IUXluho4lNdSVLjn+d0jDD2/yVhNmi3rQaxypoDS/mI+SpwwDik
	ngN7anokaHBlsvPgT3cB9bdJinKa/vlGY12QttlWXRm8hhlUCerrleF8oN28Uv9byJAOT93PQTD
	mBBbZqA2m3vnob0jOI9zuQnSn6g3VW9ndgtjcA123vj8llkz/s0yoD+OBl+e2kYNYA3eWIiEsEY
	dNXLjITQbrxCHjZTJrd5gjBA9bqnGk17ZuHNgOZAv09fec8p/X4dO8Yu8d4MtBOEj+umoNaWTbL
	acEzn+dpLDmzZpu7AMTISZmAR+lGpD/sAWXxt5JN5XgY2DojnY3W0fGTCiw==
X-Received: by 2002:a05:7023:c9e2:10b0:1ba:9ee4:112b with SMTP id
 a92af1059eb24-1c14ef97258mr1258363c88.17.1797663941978; Fri, 18 Dec 2026
 23:05:41 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-en8811h-cko-v1-1-1b3c7d84c09b@gmail.com>
 <179681861373.3148.15367302710617724617@kernel.org> <CAAoboeHxhTyomMTFcaYNREwkSShyPEnz0HjiJfH=oX71KffqbA@mail.gmail.com>
In-Reply-To: <CAAoboeHxhTyomMTFcaYNREwkSShyPEnz0HjiJfH=oX71KffqbA@mail.gmail.com>
From: Dawid Czajka <czaja52@gmail.com>
Date: Sat, 19 Dec 2026 08:05:05 +0100
X-Gm-Features: Aa3M54pxJ07nAD2m9l47Z4Hy72LKPElL84qVG3mE6Sy3JIjoUv_c2nt4iwUInoM
Message-ID: <CAAoboeGjOaLw0LseY1hVr5pNxH_W2HVRQq9Y_QH9pXmmYF7nTg@mail.gmail.com>
Subject: Re: [PATCH net] net: phy: air_en8811h: keep CKO enabled on first PHY attach
To: netdev-bot+sashiko@kernel.org
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	netdev@vger.kernel.org, lucienzx159@gmail.com, bjorn@mork.no
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026, Sashiko AI review wrote:
> - [High] The patch leaves the root cause named in its own commit message.

Agreed. v2 drops the clk_save_context()/clk_restore_context() calls
from suspend/resume and the save_context/restore_context ops. The
driver records the CKO state in .enable/.disable and gates CKO again
in .config_init() after the MCU restart, which is what turns it back
on.

> - [Medium] priv->cko_is_enabled is written in only three places

Agreed, fixed by the same change: .enable and .disable now update
priv->cko_is_enabled, so it follows the clock framework.

The two pre-existing issues (sleeping MDIO access in
.enable/.disable/.is_enabled, which should move to
.prepare/.unprepare, and the unlocked clock tree walk) are not
introduced by this patch. The second one goes away with v2. I will
look at the first one separately, together with the missing
CLK_IGNORE_UNUSED, so that clk_disable_unused() does not gate a CKO
that no consumer has claimed.

v2: https://lore.kernel.org/all/20261219-en8811h-cko-v2-1-0f43d974d4d8@gmai=
l.com/

pw-bot: cr


On Sat, 19 Dec 2026 at 02:53, Dawid Czajka <czaja52@gmail.com> wrote:
>
> On Wed, Dec 09, 2026, Sashiko AI review wrote:
> > - [High] The patch leaves the root cause named in its own commit messag=
e.
>
> Agreed. v2 drops the clk_save_context()/clk_restore_context() calls from =
suspend/resume and the save_context/restore_context ops. The driver records=
 the CKO state in .enable/.disable and gates CKO again in .config_init() af=
ter the MCU restart, which is what turns it back on.
>
> > - [Medium] priv->cko_is_enabled is written in only three places
>
> Agreed, fixed by the same change: .enable and .disable now update priv->c=
ko_is_enabled, so it follows the clock framework.
>
> The two pre-existing issues (sleeping MDIO access in .enable/.disable/.is=
_enabled, which should move to .prepare/.unprepare, and the unlocked clock =
tree walk) are not introduced by this patch. The second one goes away with =
v2. I will look at the first one separately, together with the missing CLK_=
IGNORE_UNUSED, so that clk_disable_unused() does not gate a CKO that no con=
sumer has claimed.
>
> v2: https://lore.kernel.org/all/20261219-en8811h-cko-v2-1-0f43d974d4d8@gm=
ail.com/
>
> pw-bot: cr
>
> On Wed, 9 Dec 2026 at 13:16, <netdev-bot+sashiko@kernel.org> wrote:
>>
>> Thank you for your contribution! Sashiko AI review found 2 potential
>> issue(s) to consider.
>>
>> Critical: 0 =C2=B7 High: 1 (2) =C2=B7 Medium: 1 =C2=B7 Low: 0
>>
>> If you believe none of the issues are legitimate, please reply to each
>> issue of Medium severity or higher and explain why the AI is wrong.
>> If any of them are legitimate and you plan to respin, please let patchwo=
rk
>> know by including "pw-bot: cr" as a separate line at the end of your rep=
ly
>> (one such reply per series is enough).
>>
>> - [High] The patch leaves the root cause named in its own commit message=
.
>> - [Medium] priv->cko_is_enabled is written in only three places:
>>   an8811hb_clk_save_context(), en8811h_clk_save_context(), and the new=
=E2=80=A6
>>
>> Pre-existing issues:
>> - [High] This problem wasn't introduced by this patch, but the patch
>>   builds on it.
>> - [High] This problem wasn't introduced by this patch, but the patch
>>   relies on it.
>>
>> --
>>
>> net: phy: air_en8811h: keep CKO enabled on first PHY attach
>>
>> This patch sets priv->cko_is_enabled from the hardware state in
>> an8811hb_clk_provider_setup() and en8811h_clk_provider_setup(), before
>> the CKO clock is registered. The aim is that the global
>> clk_restore_context() called from en8811h_resume() on the first PHY
>> attach no longer gates CKO, since no clk_save_context() has run yet at
>> that point.
>>
>> > diff --git a/drivers/net/phy/air_en8811h.c b/drivers/net/phy/air_en881=
1h.c
>> > index 81aa9df08deec..02578f94d6e08 100644
>> > --- a/drivers/net/phy/air_en8811h.c
>> > +++ b/drivers/net/phy/air_en8811h.c
>>
>> [ ... ]
>>
>> > @@ -1066,6 +1074,12 @@ static int en8811h_clk_provider_setup(struct de=
vice *dev, struct clk_hw *hw)
>> >       init.num_parents =3D 0;
>> >       hw->init =3D &init;
>> >
>> > +     /* Start from the hardware state: clk_restore_context() can run
>> > +      * on PHY attach before any clk_save_context(), and must not gat=
e
>> > +      * CKO then.
>> > +      */
>> > +     priv->cko_is_enabled =3D en8811h_clk_is_enabled(hw);
>>
>> [Severity: High]
>> Does this fix the root cause the commit message describes? The changelog
>> says:
>>
>>   Since the restore walks every registered clock, attaching one PHY gate=
s
>>   CKO on all EN8811H and AN8811HB in the system.
>>
>> However, en8811h_resume() and en8811h_suspend() still call the
>> system-wide helpers:
>>
>> drivers/net/phy/air_en8811h.c:en8811h_resume() {
>>         clk_restore_context();
>>
>>         return genphy_resume(phydev);
>> }
>>
>> drivers/net/phy/air_en8811h.c:en8811h_suspend() {
>>         clk_save_context();
>>
>>         return genphy_suspend(phydev);
>> }
>>
>> clk_restore_context() walks clk_root_list and clk_orphan_list and runs
>> every provider's .restore_context through clk_core_restore_context().
>> So on the first attach:
>>
>> phy_attach_direct()
>>   phy_resume()
>>     en8811h_resume()
>>       clk_restore_context()
>>         clk_core_restore_context() on every root and orphan clock
>>
>> every other clock provider in the system still gets a restore with no
>> earlier save. Other drivers implement .restore_context too. For example,
>> clk_divider_restore_context() in drivers/clk/ti/divider.c writes the
>> saved value into the hardware divider register:
>>
>>         val |=3D divider->context << divider->shift;
>>         ti_clk_ll_ops->clk_writel(val, &divider->reg);
>>
>> Without an earlier clk_divider_save_context(), that value was never read
>> from hardware.
>>
>> Every later ifdown/ifup of any EN8811H or AN8811HB port also saves and
>> replays the whole SoC clock tree, along with every other PHY's CKO
>> state.
>>
>> Would it be better to drop the global clk_save_context() and
>> clk_restore_context() calls and save/restore only this instance's
>> &priv->hw, together with the initial value set here?
>>
>> [Severity: Medium]
>> Can this probe-time value go stale before the first restore?
>> cko_is_enabled is written only here and in the save_context ops. The
>> enable op turns CKO on in hardware without updating it:
>>
>> static int en8811h_clk_enable(struct clk_hw *hw)
>> {
>>         ...
>>         return air_phy_buckpbus_reg_modify(phydev, EN8811H_CLK_CGM,
>>                                            EN8811H_CLK_CGM_CKO,
>>                                            EN8811H_CLK_CGM_CKO);
>> }
>>
>> The restore op gates CKO based only on the cached value and ignores the
>> framework's enable_count:
>>
>> static void en8811h_clk_restore_context(struct clk_hw *hw)
>> {
>>         ...
>>         if (!priv->cko_is_enabled)
>>                 en8811h_clk_disable(hw);
>> }
>>
>> If CKO can be off in hardware at probe time, the value set here is 0. A
>> DT consumer of the exported clock could then call clk_prepare_enable()
>> before the netdev is opened. The first attach, via
>> phy_attach_direct()->phy_resume()->en8811h_resume()->clk_restore_context=
(),
>> would then gate CKO while the clock framework still counts it as
>> enabled. That seems to contradict "a restore without a prior save keeps
>> CKO as it is".
>>
>> A similar sequence can happen after a save:
>>
>>   consumer clk_disable_unprepare()  -> en8811h_clk_disable()
>>   any port down -> en8811h_suspend() -> cko_is_enabled =3D 0
>>   consumer clk_prepare_enable()     -> en8811h_clk_enable()
>>   any port up   -> en8811h_resume()  -> en8811h_clk_disable()
>>
>> In both cases the chip fed by CKO loses its reference clock while the
>> framework reports the clock as enabled. The same applies to
>> an8811hb_clk_enable(), an8811hb_clk_restore_context() and the value set
>> in an8811hb_clk_provider_setup().
>>
>> > +
>> >       ret =3D devm_clk_hw_register(dev, hw);
>> >       if (ret)
>> >               return ret;
>>
>> [Severity: High]
>> This isn't a bug introduced by this patch, but the clk_ops this change
>> builds on do sleeping MDIO accesses. en8811h_clk_enable(),
>> en8811h_clk_disable() and en8811h_clk_is_enabled(), and the an8811hb
>> versions, go through air_phy_buckpbus_reg_modify() and
>> air_phy_buckpbus_reg_read(). Those call phy_select_page(), which takes
>> the MDIO bus mutex.
>>
>> include/linux/clk-provider.h documents .enable and .disable as "Called
>> with enable_lock held. This function must not sleep.", and says
>> .is_enabled must not sleep. The framework calls them under enable_lock,
>> a spinlock taken with IRQs disabled:
>>
>> clk_prepare_enable()
>>   clk_enable()
>>     clk_core_enable_lock()
>>       clk_enable_lock()            <- spin_lock_irqsave
>>         clk_core_enable()
>>           en8811h_clk_enable()
>>             air_phy_buckpbus_reg_modify()
>>               phy_select_page()    <- takes the MDIO bus mutex
>>
>> clk_disable_unused_subtree() also calls .is_enabled and .disable under
>> enable_lock at late_initcall_sync, if the PHY has probed by then.
>>
>> A DT consumer using CKO to clock another chip is exactly the board
>> setup this patch targets. Can that consumer's clk_prepare_enable() end
>> up sleeping in atomic context here?
>>
>> Also, en8811h_clk_provider_setup() registers the clock with:
>>
>>         init.flags =3D 0;
>>
>> Without CLK_IGNORE_UNUSED, clk_disable_unused() can gate a CKO that no
>> consumer has claimed, while the cko_is_enabled value set at probe stays
>> 1. Does that work against the goal of keeping CKO as the firmware left
>> it?
>>
>> [Severity: High]
>> This is a pre-existing issue, but en8811h_suspend() and en8811h_resume()
>> call clk_save_context() and clk_restore_context() from ordinary process
>> context. Those functions walk clk_root_list, clk_orphan_list and each
>> core->children list with plain hlist_for_each_entry(), and take neither
>> prepare_lock nor enable_lock:
>>
>> drivers/clk/clk.c:clk_core_restore_context() {
>>         if (core->ops && core->ops->restore_context)
>>                 core->ops->restore_context(core->hw);
>>
>>         hlist_for_each_entry(child, &core->children, child_node)
>>                 clk_core_restore_context(child);
>> }
>>
>> Their documentation says they run "deep within the suspend code". Here
>> they run on every PHY suspend/resume (ifdown/ifup and
>> phy_attach_direct()), while other parts of the clock framework change
>> the lists under their own locks.
>>
>> For example, clk_reparent(), reached from clk_set_parent() or from
>> orphan adoption when a new provider registers, does
>> hlist_del(&core->child_node). That poisons ->next, and the unlocked
>> walker can follow it. clk_unregister() of another provider frees
>> clk_core objects the walker may be using.
>>
>> Suppose another EN8811H or AN8811HB is unbound while this PHY's resume
>> is inside that PHY's restore_context, which sleeps on MDIO I/O. Could
>> the walker then use the freed devm priv and clk_core?
>>
>> Two PHYs suspending and resuming at the same time would also read and
>> write every instance's cko_is_enabled with no common lock.
>>
>> --
>> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patc=
hset/20261206-en8811h-cko-v1-1-1b3c7d84c09b%40gmail.com
