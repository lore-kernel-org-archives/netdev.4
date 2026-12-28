Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798449001;
	b=sXCJg2dK51vOYC/THbOUcheanAuH8KLlIhK5GnWsEn/4mIbYU58vt9O5vsvJdZ7AxTNN
	 /F9hCiv3tWAH7tL1eOnqRzdYzx+0cgqn3ULnvMPGg3nmsdMNg5aLgssea+5IIYYeziNCM
	 iyoSzD2yLWwKtWdc5wxav6F62LM+dKPGSstdkBqzrlDKsolzjTOyiEklAQ4XneqsY/wkv
	 lTMxsRI8Rl9OfnC4vhWcFxYESZUVmxQ0XDEe3fW5lfGpmMhtbqRTEH8GK11uD3teWunyS
	 4An398j6s2ZW7sAUmmS8BN1u9m/YeL2VFfb6kTJxLZ6DgMrab0I+bYGj2ZBt87zaN0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798449001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ycUwu2evWZ7ySNTIlLwdXvKblT+ze7/WDLhdlRDog1s=;
	b=oP44kNfaOSW5QbQjwB6g9SaQNzwT2GQsDqZw5NN7EEaepOddZjuC9IG7WeaKea4PXase
	 4dyu7eExND6oLFn9eg5OlKIElCaWRAjY2Yvhl7KC+pt4BuOz30uqH2f4UN0hREHQeYLli
	 2qi8ZmnKBzjLG2E/NgmDQi21+lw5DsUx1RM8zCLl465rkJzOa0ZczpLT8x3XKfZhf2NI6
	 fszxWYCDaj9KBo3V+z5sL8BUB1AFhnnL6OT42fAHrzwae74Uw6yE6nuDVSa+xS7WJGwk2
	 9QJxHthrZqx9JameNISlgxGsuabwEaNq024ryYDYomFpvQyQU8TA+DfMPti4BOoDN/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0oYvzYS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EEC1606A682
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 09:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EEC1606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0oYvzYS
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b8f7e93005so42440457b3.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 01:10:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798449000; cv=none;
        d=google.com; s=arc-20260327;
        b=HUv2pp5+E70zzk6jJLOXjCMZVtPng2yWK98Vq9cnSPuetXl5kCQctkAsJXrBXWHQ3/
         padC41PKrdY2d3XCCtB73GdxrWt4EClzqOco86SVfT/4amoellM6lFDlOFgFbWAfYAmo
         qDHgURKBqbL06smtpHm0zgTyU6809Dzwo/0K2Ajo15jfJ+F+cqCvADsM6wuqja6usrPr
         +6cEKbIPn+dqos6Fd/cpjEkIbl/2v0Kogr8mlB8VFNjRX6Zsd6sGJ5/BlP32/GkG2u0a
         yH6KvhTASBtQBFNQv+28MDY5U6hRP+HlPX8T+K2UzMGs0+fnPlCH4q5E/Ht2nGmjahA2
         0l0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ycUwu2evWZ7ySNTIlLwdXvKblT+ze7/WDLhdlRDog1s=;
        fh=t7kXz7hqjhXXDttCitprthYbzeqgrs6HkjOtli5Sk/s=;
        b=YW6OyhAv41Uvl5mLBZwy7hUH8NqZ6WGBU8nsUl5X6HhgkXOwxh+OBHwiOcH/3NDKVY
         K9MUydku3M8ytDmbKyzW7X0PEgTPeTF4URCaDpupMJdgtR7yzFSt3yUuV+3RE3lS3tlZ
         n+EZT602oqXpgYOu6xcGItQCR6XoXLrzzZFyFarO5DERwOeDojS+Tm1EvfZGfim318q8
         6nNea4AK+9WKkYLSAf4fOW3XdRvgSKcxrQnxMrmaN9YGjgDx0HkwptOxR5ngGseFhonw
         1LvlR7hzA5gMYuU7gqrKscUeS0sjqrvvgrHQmTs+XXa1ZYFv2jTInZkaGUzp4VHQmGS4
         jQ2w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798449000; x=1799053800; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ycUwu2evWZ7ySNTIlLwdXvKblT+ze7/WDLhdlRDog1s=;
        b=K0oYvzYSog7WXGQFq4BUpxT0dd9Utjibh/LDiDaCDR5dDabLl1O/RoS2T7jlvV2sw6
         Zzn2gehkvk/EA2DETHZ1eaR8CuvF8yUS8BoqJQM1aZooU45mMqjKbXrfgCKMnfExqNF3
         GCSnJc42lp/+GYREsgXQ8ViuJ7EP3Cr/zTrA6Cp+IcVAGCbr/0fMYwJul9VsUyteYpyb
         SbagvJi5bPY/2Yj7Ub1lOt61WUxSl+rJs2lJ0S5YH3/Umt2o0A+LyX70+ZOmRVtz9gW4
         fJHSMEzeCAgeL3PX0QZ6rUqYHKY0920iL+4qov9ZDqt17DwcgZb4jkUcNpVfLarpg1ny
         aqGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798449000; x=1799053800;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ycUwu2evWZ7ySNTIlLwdXvKblT+ze7/WDLhdlRDog1s=;
        b=zcl1camGYyuTp9gBdsUCTH8RCAyvCvgIe//WY5v+HJT7SM7JKH8QMRduIerwQHs89v
         3DP8ShBnNiGLc0848pS0/3fl3QLLaObtchg8RmwUCO4dfTPHiG7Qd92Tetabu0IRmW/8
         YvLbXWyeiRpGFkOye0LmXNZTe6550NU7qqOmxsybKZ+IgnsZjUlQhyGEfndrC1FP43lM
         FlaquehbHEkA2LHkgkBuJzcLC+Q6pGH8/F+/ajG4iCttw4N/7w/gtNLBZLwaE0T0n0i3
         RDsNfi+rE5ZmWfuDTce5JhjHJfvkuxqxbBKZFA6V503suaXSl0NDRHRu1Joq8wcEFafD
         4icg==
X-Gm-Message-State: AB4q+uFNuRTAUxjTgoWRtpK3jw81P/PYOegk/yvuHCexM2/JgoHQjRZr
	DVbjBMBc/IVoCWHmxjunBhXu3WhyEl7t1L2gWswJtPTaGOecw+kVS3nwUqI6rrym5slS+MohaiG
	NPGW2GD4q6gv+a+6vbC1faZqsJDMc4B8=
X-Gm-Gg: AZFdTZcYrVV5Icd4R7engscO3ys2icMnY9FNGuNFniW1XZI4XdntUTXIu/5YF3vsmwK
	+MFdxRHEt29IcW6s/4uZa08dnCS391qoTX3srlJB2IgHmdOj6xgPKJJccabf7vPQOWHmbaHQrlo
	cHMNqNMgHdAi/OtiH4Clr11eyUCZy/tjvDSOPmDGWcV7bAnzEB0b03U5fqQ01pse2Di1X8IhY3u
	19HPKdZuXy6+M1VAG4HN8i18naicipJFWzfesE8uvY9uEW7/xeOTSLLQunxv7s9qmg8/yGIlMiJ
	M88Jlr3DIz4hovhi1B2/jd0cBUT8jw8rVF4HdnFMFMLD70QfYwEMk14wgbCfKJ9EdbFQkDymsFg
	fYQjFi6nNUFVuroesOmD5GhhqiemnU+wP0QA6yzhxTL+d8b7XG9mF3o5k5vZRe8vzzj5Bi9weXd
	oNujVpkJ+CKzlA77u5UOUnPH8yi+sULYE+/UCvw1wbWLpPvJ5vWhekBPkSBZjxbFEU6k2HroApT
	vaa2b4e09CWg6fQ6HMc6umRBDw3r+1tAIBD9TuwacbenDQjoVzk2dvOo3cKkQ==
X-Received: by 2002:a05:690e:4513:20b0:682:a09:a26 with SMTP id
 956f58d0204a3-6820e999bf5mr2956665d50.2.1798449000341; Mon, 28 Dec 2026
 01:10:00 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226201728.857489-1-kudzo51@gmail.com>
In-Reply-To: <20261226201728.857489-1-kudzo51@gmail.com>
From: Jonas Gorski <jonas.gorski@gmail.com>
Date: Mon, 28 Dec 2026 10:09:48 +0100
X-Gm-Features: Aa3M54qqrabo2G3hDuAcJuPX7SWGwSYbfhLcfTqayJpC86-pVZJ8M0Fsm01RD14
Message-ID: <CAOiHx=ngwdu6G9fPw_t9ihsaT2q5fvC0tBTH0MQ3NJyW8500Hg@mail.gmail.com>
Subject: Re: [PATCH net v2] net: dsa: b53: enable assisted learning on the CPU port
To: Kordian Chmielewski <kudzo51@gmail.com>
Cc: netdev@vger.kernel.org, Florian Fainelli <f.fainelli@gmail.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Andrew Lunn <andrew@lunn.ch>, 
	Vladimir Oltean <olteanv@gmail.com>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Sat, Dec 26, 2026 at 9:17=E2=80=AFPM Kordian Chmielewski <kudzo51@gmail.=
com> wrote:
>
> The switch does not learn addresses from the frames that the CPU sends.
> b53_setup_port() turns learning off on the CPU port, except on the
> BCM5325, and frames with Broadcom tag opcode 1, which names the egress
> port, bypass the address table anyway.

Nitpick: sending frames with opcode 1 is unrelated, as they only
ingress on the CPU port, so the CPU port wouldn't be valid forwarding
destination anyway.

> So when a station moves from a LAN port to an interface of the same
> bridge that is outside the switch, for the switch it stays behind that
> port, as long as the link of the port stays up. This is what happens to
> a client that roams from an access point behind a LAN port to the Wi-Fi
> of the router itself: the bridge knows where it is now, but frames from
> the LAN do not reach it until the old entry ages out, which takes five
> minutes by default. Commit d5f19486cee7 ("net: dsa: listen for
> SWITCHDEV_{FDB,DEL}_ADD_TO_DEVICE on foreign bridge neighbors")
> describes the same case.
>
> Let DSA put the addresses that the bridge learns on such interfaces into
> the address table, as static entries towards the CPU port. DSA removes
> such an entry when the bridge sees the station on a LAN port again. This
> also stops the switch from flooding the frames for Wi-Fi clients to all
> LAN ports, which it did because it did not know their addresses.
>
> Set assisted_learning_on_cpu_port in b53_switch_alloc(), which bcm_sf2
> uses as well, and clear it in b53_setup() for a switch without Broadcom
> tags. In the bridge setup that Documentation/networking/dsa/b53.rst has
> for such a switch, a VLAN interface on the conduit is a port of the
> bridge, and the bridge learns the stations behind the LAN ports on it.
> DSA would add them all as entries towards the CPU port, and they would
> lose their connection. A switch without tags keeps the old behaviour,
> including the problem above.
>
> This was found by chance in the driver code, while working on OpenWrt
> support for the TP-Link Archer AX6000 v1 and analysing the feedback of a
> user on GitHub. It was then reproduced on that router, which has LAN
> ports on a BCM4908 (bcm_sf2) and on a BCM53134 (b53). A station moves
> from a LAN port to a TAP interface in the bridge, with the same MAC
> address, and is then pinged from the port it left. Without this patch,
> none of 15 pings was answered on the BCM53134, and on the BCM4908 the
> first answer came about five minutes after the move. With it, all 15
> were answered on both.
>
> The kernel was Linux 6.18 with out-of-tree patches. One of them lets b53
> use Broadcom tags on the BCM53134, which is behind a port of the
> BCM4908; mainline does not use them there. With the tags off and the
> bridge set up as in b53.rst, a station on the BCM53134 reached the
> router with this patch (15 of 15 pings), but not with the flag set for
> every switch (0 of 15). No selftests were run.
>
> Fixes: 12f460f23423 ("net: dsa: bcm_sf2: add HW bridging support")
> Fixes: 7edc58d614d4 ("net: dsa: b53: Turn on Broadcom tags")
> Suggested-by: Jonas Gorski <jonas.gorski@gmail.com>
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
> ---
>
> Notes:
>     v2:
>      - set the flag in b53_switch_alloc(), which covers b53 and bcm_sf2,
>        instead of in bcm_sf2 only (Jonas Gorski)
>      - do not set it for a switch without Broadcom tags
>      - tested on a BCM53134, too
>      - dropped Florian's Reviewed-by, because this is a different patch
>     v1: https://lore.kernel.org/netdev/20261222124254.362678-1-kudzo51@gm=
ail.com/
>
>     I could test only these two switches. On net this is compile-tested o=
nly.
>     In the first test on the BCM53134, the kernel without this patch had =
v1,
>     so the flag was set for the BCM4908 only.
>
>     When the conduit is a port of another DSA switch and is in the bridge
>     itself, without a VLAN interface, the flag did no harm in my test. It
>     even solved the problem there: after the move, 15 of 15 pings were
>     answered with the flag, and 0 of 15 with this patch. b53 cannot tell
>     these setups apart, so it is off for all of them.
>
>     For stable: up to 6.12, b53_fdb_add() returns -EOPNOTSUPP on the BCM5=
325
>     and the BCM5365. With the flag, DSA would print an error there for ev=
ery
>     LAN port in the bridge each time the bridge learns or removes an addr=
ess
>     outside the switch. Nothing else would change.
>
>     On the BCM63xx each hash bucket holds one entry. If another station i=
s
>     in it, b53_fdb_add() returns -ENOSPC, DSA prints an error and the swi=
tch
>     keeps flooding, as before.
>
>  drivers/net/dsa/b53/b53_common.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
>
> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_c=
ommon.c
> index 686d5eaf0bbe..6b87ed81fdef 100644
> --- a/drivers/net/dsa/b53/b53_common.c
> +++ b/drivers/net/dsa/b53/b53_common.c
> @@ -1406,6 +1406,13 @@ static int b53_setup(struct dsa_switch *ds)
>          */
>         ds->untag_bridge_pvid =3D dev->tag_protocol =3D=3D DSA_TAG_PROTO_=
NONE;
>
> +       /* Without tags, the conduit or a VLAN interface on it is a port =
of the
> +        * bridge, which learns the stations behind the user ports there.=
 Do
> +        * not let DSA point them to the CPU port.
> +        */
> +       if (dev->tag_protocol =3D=3D DSA_TAG_PROTO_NONE)
> +               ds->assisted_learning_on_cpu_port =3D false;
> +
>         /* The switch does not tell us the original VLAN for untagged
>          * packets, so keep the CPU port always tagged.
>          */
> @@ -3479,6 +3486,9 @@ struct b53_device *b53_switch_alloc(struct device *=
base,
>          */
>         ds->vlan_filtering_is_global =3D true;
>
> +       /* The switch does not learn addresses from the frames the CPU se=
nds */

It's not that the switch can't learn, but we explicitly disable
learning when b53_setup_port() is called for the CPU port(s) (as you
wrote in the commit message).

> +       ds->assisted_learning_on_cpu_port =3D true;

Neither BCM5325 nor BCM5365 support disabling learning, so their CPU
port is learning and thus they don't need this.

Best regards,
Jonas
