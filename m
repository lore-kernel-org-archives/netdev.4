Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798211516;
	b=ipEPgrBNE1e1RbPRex5L3OJTLEr7cWwC5zugoEJ3EcHoJm7T35ux7335RFmADB8WDZFN
	 I74HCJzhZO5OCp1DLNYgP4g6eb2w+Yo6WyA4FPlwDC+Gt9nk683gkaToWnNFnfCLhsMcp
	 8pdzPI09OzRBXVE0Pj3u9uweojmlYiXVMi6MzQJ1Jtu0veyyejqfF9Ot3HYNU/jSG1GrL
	 PoqHmNEeHbLXk2pq+0lWCqLGKZD+V0qQ9g7ZnzQh7hu1RI4P/i8isAhaBzCTRe+VHmVdJ
	 0DV/XcWkfKt8k658RHqUcpA4U0DaysZc6nE7w9tang02PBlstjeTjOMhpwIkoyFOegQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798211516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C+U2u8VmXDKdDBZ/DRSLC9WFOQqKZTKsVmXoAbq090o=;
	b=JkgCQVAxv8bQSDRcysDzYTL0qghYkCbg6cyWvWN7m6xrdmNi6n8FqYFW68Z3r30KogKp
	 WgPr8Pkx8o8vxL6ws6R+Z50+OhzpmslSE2t/Q2Tig/Rnv1JsIeochh5+2X04ktHSoU6ws
	 VcYew3cPuzRV9pLOgqDRpuGHb3fSdeNlOuysCBUPKT36JF/wa+3gYRhkpebm80GDay1O+
	 eXgXy3TeE0sPwGCX78lhM4ShmVS/IIkL5auXTtBCB/Sy5Qvyt+WbGltPhr8grXDLS4GqL
	 CFAKbLHJG0onFX14pYzkmSZR6PemxD+f7cpasgbo4cTvKOpSURWEoAI6/Ef1WQnsW/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNX8Wanx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD54606A31F
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 15:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CD54606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNX8Wanx
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-681f48a0295so2518435d50.1
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 07:11:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798211514; cv=none;
        d=google.com; s=arc-20260327;
        b=iSrK3pkS0r7eDVULv3oFRIQ+00OHqQSN+gqoxBjf9s/XtHMBMcVx5vuf9H6iUSDZ0y
         R6AmbcQZQdDGltF9M1rpdh8sLchtwaBKrLyhKX2Mi7bFMetIWCF92n7Z+mq1P6VxR2zx
         p2zEOKC82elx4zxgZb/3ru8Ur4cSbYMJDC11p9K2Jm9GyuGJjbwoYk1sAU5RvTvNSUoO
         BeIGjhd22Sz9lfHdn/bv/WMMdwPXrISqSKPp2xydCZM3kQmqBarniuJ1VLobdO/qwne5
         +lApz3tGOILmXRQGel7AYTMEfCPospyMdcZuSeXenBuTdOqRZ7F6g+i7Qp7yQYfKO9qb
         JUcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C+U2u8VmXDKdDBZ/DRSLC9WFOQqKZTKsVmXoAbq090o=;
        fh=Va6sbzo58GadWPBLTVdAMi1k9T937zE8wx/t67A7CP4=;
        b=jRteYWQ+B11EE0TqNEweEiRDHJ/EhaMlEoiM0E1rihq2Zpzd8+ttrh5CcQgV9oRwab
         lOYsOV25wFVq6Fsr9H+YSiyvr4ls/Rs6tNDyYAM+Rh50UxOsId1lHDFbPNwzVXeWP0/a
         99OsO3fzUnvncd+AMUPUefnM/PeeEUcQjwhHW29lLKGIKCWUkfZEkzgVFRAl/pecs1I4
         PIOnHDIvP9m+gQ6dJ2H+S0GgCWawUA4KIHj3PCAQHDq9b26hdsrGafTiU0/EEBPaNC9M
         EE6Rd261DiNoBAa9fjM7fVrynJH7UMoIZrgJSrPSLaLQVPDN7HnwbVq4MeNTNHu1fKga
         wlgw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798211514; x=1798816314; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C+U2u8VmXDKdDBZ/DRSLC9WFOQqKZTKsVmXoAbq090o=;
        b=FNX8WanxOuLxa7LqbqiygdODnbmsZkDRaSAWFntB+Yv9BWB1PgLaL+F1FuysJjyTrW
         JtjqcEJDpGnhM6PBCmtVsm7z+uwenoLo2zEC+lyAr9uDuUVsoH6wwqxJFFR4xe2JBZ+O
         IKRSL5kWrGicUT6eDVvoEO54oBWk9nFvHDdVAT06DeGKigmd0aEk+6ovW0xmp14RCVa/
         hG/t9/b6W4xHGvEKhUzquqc33FSS10lenrBfTilmgPYfJJ8vPPWrnZ7cc9ALLcwB/dut
         bVKy+XDN3Ik8WXObTRii9mS0eOuQNeixknFxrnxzKju02V62JjBthKDwBDXfTtL/sKQu
         1L3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798211514; x=1798816314;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C+U2u8VmXDKdDBZ/DRSLC9WFOQqKZTKsVmXoAbq090o=;
        b=QcGBUgfrUXF7LE9DEzinu4BWN5azvJR93ki54bu6WgeECh7D/eok86XXKrUpXTxjKB
         FH0bcorgulDBYLxt/goUqt89SWQ2qkbOqier0xzAnxYiqL89Pu5VFVvkXOQDxmFtG360
         Bl+RTyP2seCWqdXdH74i5F/mDuP+TdDMdZ/pgIXURxc2V5+OKqzWMGZUjgmvhActpkgi
         fdfglsq6+xpoBCox5tq+xo1vkwrrP7hOLvtZsZlk1BCwE0AtQ1Ssha/XcgosRrSYojZM
         nZDYD4Gtwa6Uh40+tVeqE8BHF5EAkaWTeJy3OXs8pu7CS84Lbbhy3Dj048P6peOgUAjT
         OAfQ==
X-Forwarded-Encrypted: i=1; AL+hErH2z19NrOKym6xkQ2q/osn+545naXocoKjBYzFvnWk1YJb9GHK93zZBXSSoPeoD5atN6sOJ3ic=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsUrJLZNAGBB1JhqLLdczQLxHDjcunS77QXj6WX6C8wnX8kwpS
	epLXeit/cKh5Kj8F/YANDYjGojLur1vrVBuBqy9kH4kPsT1WusnnKnJa5JIvPMNMo0tBG6Opnoa
	/eUYdgmWOc0QMttUvANlECsn2LGq4buFP+g==
X-Gm-Gg: AZFdTZfpE3xOpyMyimmz20Zq5XKhs7lMfxYg8iRCiCiqPWnVeWKTqlU3GlxOQDTMF90
	SVlBHwyhSETG/FF3v7tjpuEoZTFZVkvMEyEFA58cpiTeEZm6fLQNyXXi6Fd4Kj9X+TKQCa9HlIY
	HZQI8JZKViDJbI5TYSvFM8iTpmrtpDN2HhX2Y6P33nccqVEX/4qZfWkgwXzZsYwwqGmPrbM+vSA
	ACSGUOGVxchZA+RbADaEDX7AZW/1Yqyw9N/kAdj1XJ9umoJSNch8b7LKAxxv2A+U2HsywKRRYvf
	1b6Gh1hxsVGacOKq7Os1EAHuDDhp1aIF7xr7+gbNpr1psSXgS0M04pcnFX+aoCVD37lsRlL4r54
	6VfxXPJ+bggg311wS2hkK+70F0/JqE+GR/KbdtfOzFDfrgFM1Bkxqh5RtboaBSQSKCUg0OLIXGX
	tB37ZOCJegsES9oKVd2PXtI+QVhWo0b7GAR1YSzla9WD5KV0eJ7xpkIkgFH9jVnDp2KOdEjYfhj
	7vLEcdUt11tXdi7mdaUaNrjAwNe13cRYVCuqprbSqwOhVv7DS09gFZUoacdng==
X-Received: by 2002:a05:690e:140a:b0:677:cbe8:4fce with SMTP id
 956f58d0204a3-6820eb77223mr3003815d50.79.1798211514175; Fri, 25 Dec 2026
 07:11:54 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222124254.362678-1-kudzo51@gmail.com> <0beb4c83-edf2-4ee6-9ab2-fb5a384b70ed@broadcom.com>
In-Reply-To: <0beb4c83-edf2-4ee6-9ab2-fb5a384b70ed@broadcom.com>
From: Jonas Gorski <jonas.gorski@gmail.com>
Date: Fri, 25 Dec 2026 16:11:42 +0100
X-Gm-Features: Aa3M54r8m21OuobBTmazN3Z5OVxaErv1q1Bz_nlxUVMA_aYY8q_-Rz5Xa5JuYEA
Message-ID: <CAOiHx=mqK0O3POsw+Ku4LMmz4zLM8QcaQjbMc65Pw-VU7dBiUg@mail.gmail.com>
Subject: Re: [PATCH net] net: dsa: bcm_sf2: enable assisted learning on the
 CPU port
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Kordian Chmielewski <kudzo51@gmail.com>, netdev@vger.kernel.org, 
	Florian Fainelli <f.fainelli@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
	Vladimir Oltean <olteanv@gmail.com>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 6:10=E2=80=AFPM Florian Fainelli
<florian.fainelli@broadcom.com> wrote:
>
> On 12/22/26 04:42, Kordian Chmielewski wrote:
> > The switch does not learn addresses from the frames that the CPU sends.
> > Their Broadcom tag has opcode 1, which names the port to send them out
> > of, and such frames bypass the address table.
> >
> > So when a station moves from a LAN port to an interface of the same
> > bridge that is outside the switch, for the switch it stays behind that
> > port, as long as the link of the port stays up. This is what happens to
> > a client that roams from an access point behind a LAN port to the Wi-Fi
> > of the router itself: the bridge knows where it is now, but frames from
> > the LAN do not reach it until the old entry ages out, which takes five
> > minutes by default. Commit d5f19486cee7 ("net: dsa: listen for
> > SWITCHDEV_{FDB,DEL}_ADD_TO_DEVICE on foreign bridge neighbors")
> > describes the same case.
> >
> > Let DSA put the addresses that the bridge learns on such interfaces int=
o
> > the address table, as static entries towards the CPU port. DSA removes
> > such an entry when the bridge sees the station on a LAN port again. Thi=
s
> > also stops the switch from flooding the frames for Wi-Fi clients to all
> > LAN ports, which it did because it did not know their addresses.
> >
> > Tested on a TP-Link Archer AX6000 v1 (BCM4908) with a station that move=
s
> > from a LAN port to the 2.4 GHz Wi-Fi of the router, with the same MAC
> > address, and is then pinged from the LAN port it left. Without this
> > patch none of 20 pings was answered, with it all 20 were. With it the
> > station also answers all 20 pings from another LAN port, on Wi-Fi as
> > well as after it has moved back to the first port. With a TAP interface
> > in the bridge in place of the Wi-Fi, and without this patch, the first
> > answer came about five minutes after the move.
> >
> > Fixes: 12f460f23423 ("net: dsa: bcm_sf2: add HW bridging support")
> > Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
>
> Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
>
> I will submit a fix for b53 separately, because it's clearly also
> affected, thanks!

Since learning is controlled by common b53 code, shouldn't this be set
globally/unconditionally by the common init code instead of requiring
both b53 and bcm_sf2 to set it? AFAIU only one fix should be needed.

Best regards,
Jonas
