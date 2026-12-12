Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797102961;
	b=cRUUGLKX1H3klSduTcRWaNleccAvjG2KgIHWoe1vXs3EqZVcP/OlfDijR0AGUHpD9qLU
	 cLBvw9YiBCQBnzBLfQWzQyzt+Sp6sH6CFFk0dZct7YH1ks3WXTv+z3/roYAJVnOBPFMqf
	 CHt0RfLzCCJvYgH0F5hN1skd5X5yESI9ju/czTCYqdNEvDAPtOc7WWuoYW3C1bvn2VDwX
	 gJgNCbritMZp8csZRxEJDDbrglaFJ7NIE/lYnKSdKwqac3QkeALUY3Jv0VlHSeGVW5abw
	 OPP3RE9ZW2wi600ElVzMhghZy2lhFH4zOCKmGbP2l8+hutbbZyTHB1SKCPoRmuuUf+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=cXqw33ix+cE6lz1Kuw9/jgSURrAivyCZW844cccMI0U=;
	b=UQrjg3tJrQW4lUrew2cNf+xIPvNwVPe1hLHUkiBfjKdPcjeCzWQiTRcORjMXABD1gI1m
	 SI/cZeSJHPIcCPB/vdCM/czrYxxepgeFCC69FPJM4n8v+AZrBIXvNWgVeVCU6xYWRak9Z
	 GZA+Fme+ssh5hmCCXTqutYYQ8qkb5hQ2RkGfyfX/wLt+Sh8sNmjYt8DVaDfpF/Po7SOlo
	 iAg/asyCJrKOUXDgYR7HJAXGeo1OXET7GhHBmzX1KrAMEgi37NgiRfuPH3t5e+KwJJvRD
	 FbIPye3wleFLMn9+bEB1GW1HsV8nodE0Ktk5AOQYcNmqdh0YibThMzn4AR29UCDtlNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GTG+thed;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A68606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 19:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4A68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GTG+thed
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67db89857abso2227764d50.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 11:16:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797102960; cv=none;
        d=google.com; s=arc-20260327;
        b=gS9nrj59kTZqDT6BE8YMOSx/ie4sYoanSK4el6TGLexLDkMm2stA681ZzpAtum4Itg
         759betEgOnXGiZqe7q+uxvAxRzS7coBc7aKq9d/XdXjvIgjllmqPIwp2eAjYd/z7vcp+
         cBFVZGa4LKV/3XPD1neSv85ni6LQFnVBs9sfYDoK+JNBmo0oSN1c2a8rFLaKREjW5GZj
         cboegdrlB/eHf8pQPBLN5tJXakr34eko6fv+7L4Qxy7OlQC2+3C+ljN1xtkAdyouNQRc
         kfwABj/WoJn1IdqIqQr7qPPzmi6m2XGFXxBRhukrvHQJhfKCcvEdbFp893pXUGmE6ite
         CQrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=cXqw33ix+cE6lz1Kuw9/jgSURrAivyCZW844cccMI0U=;
        fh=rYAvlRgrQAcq44c2c4EC2s8z22Xtcbn8NZMmmm+Jx/8=;
        b=DBgUKA2Zm8JUY+eDCQFN7gk25BYlxZgX4mPXsHsgDyspLRtdOMMp2QU0xeQa0r0yZ3
         NKzKGiaWdD+8rkeeHE5H51fsFS7WAseGUU15ub+qq0ozHAm0CVanVMtfipEJloXlkEBt
         ywvfpfucvE1GsREjRZB94gTGowaPzKuUOrwfiWFziCViRuTun1fSwKbIgtRqSjcue2Ff
         IalPi4TNQOLUK6mobkk88qVb++EuzMdBts0qEKOepfvH7WIx+4ayCn7kAIpIbvjlEhX2
         P4ucZ20EnkPT56i4YjWfXHOIWeBj/M1zXEYfWlvB+M+dvJUGRjj90r7VyF9v2XuAqPP7
         W5HA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797102960; x=1797707760; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cXqw33ix+cE6lz1Kuw9/jgSURrAivyCZW844cccMI0U=;
        b=GTG+thedk3b7w5wqqYu7SjTmxnz7nybU2W2oLuxcIazXuuJsHXuvv2UdaR1DrvP2sX
         SJpetSRw6jhHqTigA3yxog+L4VF1myOaxray8b+6VQuDkao6JZCM+yAJLEvy4tXn2dwy
         Ata0HNJX7uN1zR/7sO2Y/1Yn6TuxsU5tDVSzSB7asufApqXssQ2UFNjU/K0hhYqWk0/E
         bT4MXa60Yd/+ogKoJIAlbf45AL18agw50MMVAxUY9erO/v2aRfsGGW8gwWkjrWMrXyB8
         gHHjSuXqsofIjBeiMdxYHWnDMC6+/oNs7AUDEgAVlzYrmvJKET9KGdHOdKNR2odPEtGn
         xQmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797102960; x=1797707760;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cXqw33ix+cE6lz1Kuw9/jgSURrAivyCZW844cccMI0U=;
        b=XAhzy5Fx5gQMEwj5BJS0WeOZJ8J/5/QlgCAM3R2Ak1TpUzxMibCU6fHnLm+d4Ilncm
         TWEVZErWUJ1icsoOiNmwOhdAEvDavoTxv1rM68KdRjLJHcJFhjkTak90+ZC64w/loazR
         nVX+kMmJSN5/ywxQXgbq8BwyG1lPxa0rD1qz4F049tTpl+v/7Lq1MI4v7GeksnjCFOr7
         Jx3GL1j1oBQnagszyGBAqMHUr8o815jcAjZfyw7x2qkcFSFpGfUdyKw1Q5Ft2JGWSLVO
         pnEWDlVgFAY3FN/7a4bn31HT0BTjD/uOb22bZq5cERyu5S4FvfkTSiy0rB4e2uP56hCu
         BRdw==
X-Forwarded-Encrypted: i=1; AL+hErHxZm7Lngx6zuPFRXp7zfrLycG+YMOAYCKIYLMqaa4TwK25E3wmddgYLdchAS1YuqMyvetM77M=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8gx7pfgbTMt4+8wGx5RyNQdLCxlYvfMpJoCjg68F+n7DcktEm
	Jj7IR5XGxifb6o/T+jwLMdjcLy3r0gTwi4p346Salsp3JIkvDnzZgnQVVR4qOD3wlFTfKP1T18i
	Ze1cOzoPacifXvvvbAubXPvs3HqGPCqg=
X-Gm-Gg: AZFdTZcDK/M4vlG9Ghn5XB1B3p1PVroemck8TkBJdJBLVW5TT8mb89s/0e3ln629/QV
	YJB265gs1YyukGmFBlWfNmhX9oTdY7ugOL3UPvJ+lPLEBJHoKFHvwNwkkITrA3dX/DeD1ehmDvQ
	X6yiRBdwC15Rgkon75Dp+0aJcpuFWed9Ln1KZzCYbWdZToLjdnMwXiZsilM8UIRA29pgoocCtZu
	PBTKRqa482S2TQFZnJlXx6Jlc4GfM+/L63liJnzA6mWrrXVtso5OHky3YiJF9+LUz1WLBWoslJL
	JoNj41tj39oZE+B8leigOkhAymNVzSyV6w35bmuacq8FVNGfXphlKxCWzXtbcsfF8jPzh67uVqF
	G0NXIDlev7yVNVsVSYNfVWxK1C2paDJTplVbluuuOGRl8OMtqZ+ksQZ3W70oBACKgBiM1WBK6Z6
	6KhLZCasEihIdoyvqaibA=
X-Received: by 2002:a05:690e:130c:b0:67d:d7ee:e25b with SMTP id
 956f58d0204a3-680644a5502mr719646d50.79.1797102959901; Sat, 12 Dec 2026
 11:15:59 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <c445d2af-893b-4249-ae28-765837afb33f@yahoo.com> <e94d8f85-6fa1-485a-9b8d-6daf3fd78f1e@yahoo.com>
In-Reply-To: <e94d8f85-6fa1-485a-9b8d-6daf3fd78f1e@yahoo.com>
From: Gustavo Foletto Mora <gusfmora@gmail.com>
Date: Sat, 12 Dec 2026 16:15:48 -0300
X-Gm-Features: Aa3M54pbRybVs7bIyCd30Tpkn2FaR30x3ANaUqe1keqvHU_pSRb1RsExhjp2Sc0
Message-ID: <CAK+kzgxnOOQgdMF5ZnD7GDM4NS6N64kj2tp8S7_XCAvtCKVb4A@mail.gmail.com>
Subject: Re: [PATCH net-next v23 12/15] net: dsa: realtek: rtl8365mb: make
 L2/LUT access work on family D
To: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org, 
	davem@davemloft.net, edumazet@google.com, pabeni@redhat.com, 
	linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	alvin.sipraga@analog.com, kuncy7@gmail.com, fabianotassotti@gmail.com, 
	gabonpivovich@gmail.com, contact@c127.dev, o.rempel@pengutronix.de
Content-Type: text/plain; charset="UTF-8"

On Sat, 12 Dec 2026 at 12:32, Mieczyslaw Nalewaj <namiltd@yahoo.com> wrote:
> The L2 lookup table on family D switches (e.g. RTL8367S-VB) differs
> from family C in ways that make the current FDB/MDB code misbehave:
> [...]

Tested on a TP-Link EX511 v2 (RTL8367S-VB, CPU port 6 over SGMII at 1G
to an IPQ5018), with v23 applied to OpenWrt's 6.18.44, loopback cables
between user ports and hosts in network namespaces on the board. All 68
tests passed.

A VLAN-unaware bridge put port-based FID 1 on its ports and a VLAN-aware
one none (PBFIDEN 0x07AC and PBFID 0x07AD-0x07B1 read back), also after
each vlan_filtering toggle, with nothing left at the end. Static FDB and
MDB entries steered and restricted traffic as expected, with VID 0 in
the unaware bridge and with the VID in the aware one, and deleted
entries left the LUT. Unicast through the unaware bridge passed with and
without learning, and a port alone in a second bridge was forwarded in
software, isolated from the first. The lookup-hit isolation action
(0x0A10) read 0x0001. The error paths were not exercised.

Full results:
https://github.com/gusfm/ex511-hwtest/blob/177154d89735290a69ec615484020fe3bb603f98/results/v23/results.md

Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
