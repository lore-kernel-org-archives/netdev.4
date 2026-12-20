Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797742115;
	b=XKK/1EqesBwugcam221Y/NE1wDtlOicedsckrKj1387QX7ln03rVTAlmWThUblkTfM5p
	 w8/LU8ifMh9eHE66eldfT6rCIXbup2hyh1qIYXq2wxJ9Ffi+Sbw9lIwdwpmuewmdU+Ggm
	 a2Qx8PnjzIz4bu6LP/kwdi5y8YULZazBXyguPdWha5yXto/0LJGzUcPsmjK2rzXZ8BRxB
	 rk9SvNIXtSAB7Lz3+3ZbaUUfHke6FjjazHP48nEkuBJr43SgVRQdrofeWqbNzpc5q+b+b
	 a1qbiXtJIjAJpyMNsnICK7Err75i3JgV+msn1CekV557achLnOYIjlniTI9WcaZn2Pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797742115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=mYXMoLx2ArENo9348hfL8k/5Fz+p43UwZatnmlH5ofI=;
	b=ylvzJxNOlFX+7WOOMa7LeddaCC5fKu5TcIxFZbXN7aEKZLJwBc0xCkbKq9Lua9sM622v
	 Sj2PFCb3H2jKblPbPTwraCe5A5jpan+rI4BpAG0KXcii849iJY//WJuO40H/vH2XIwhQ1
	 cMzpg379tMWmgzP/sFRnHoNuv/kx0FXdzlN4erS1z+eELGXmzteIB2wqEqc8F2FPFXdBV
	 ZYRqnpsBGFJjNI4oJ6kTZVNnfg6YkoXObY8LL0BM2t/6ZwIJCCu7c7pXSre+HTr6v99mQ
	 YArd3PCh615gU1aqCO6WfdLl8ATe/RyUcKIXNwohKaS+WV2SReQaxUyfqAgeRvVE7Vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IOURroa/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53CDF606A325
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 04:48:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53CDF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IOURroa/
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38ab5b0184aso197602eec.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 20:48:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797742114; cv=none;
        d=google.com; s=arc-20260327;
        b=eTf0xXAqpVXTKZy27p/iVFpm028AlGa1SM4s/H6A/kNyId0MOnDUqRX2HVntE1aCQn
         WR5MxujpFgf/fiL+OiEuwmiI2bitRKSICWHdDTfb1Jw+aIC2GNXZZwHPs7UzyBvtLSeA
         Zfd4Z2TLzBq7RlORIv7mJhKHyPgCTePTOWt4ZvP4qRkVmn+c4QDYiUiXvCn5QxgnbNGF
         x1JTYBxl6+hl5FjLB4cKrAgntbzI6SFXelKoqiVUnBYBJ+jCLsXazvqdrW2qHuPZvtyt
         qzKHrHDnNC9f4nlaJxwARDurpK1E8YOfbZWzZYiBgZS3aI57n5zp1NMseG6OKxEJBeLn
         EGwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=mYXMoLx2ArENo9348hfL8k/5Fz+p43UwZatnmlH5ofI=;
        fh=cNH833j6OhRSnZfo0MsNT4jJX1owRffh3w6rmtnyCIU=;
        b=rElcvGFrSeCDV2HPcFzGgbMe3G/+nU9EYb6T4vyqF4ePIYznNp0+NMEWV1izcOus/3
         fGrppMfXJMYFylwhFKH1qh8Iw4S5pLLQNKWfrXk7+/u0QMHEPg6SvXwQQ7IgTqC3QfWb
         bcLxgdXiFgxbpRPkeHBvnWZymCbcu6uOD0mJy+21zLfsyPGqofayqYhHcQSvQt1C6E8f
         TABAWZSCwfG3ZcXIGUPqV/90KGIaA7k41bZov59qZ89a7MZ8/UYeg8Oz0BW2PcuFZEkN
         La4XAZaVCHUK6TZAdgf7TAw4yA+0qMKKPRqfgQ0kP+1IF63AIYfLrbI8ODgrTUJwNxeu
         wZKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797742114; x=1798346914; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mYXMoLx2ArENo9348hfL8k/5Fz+p43UwZatnmlH5ofI=;
        b=IOURroa/Q4tp+V+aSHpo9hAV3LPwKDMnaKk+YH9nRk81psy2sThMcl1kk9+f8xNA87
         zpzXQL/vtVIzlfDdsob2l+3/2RU9+bSV/q3ZtAg1zhpzae0lWFOO312gXsdMgf5y1hHF
         l9e2qAgO0YCmKj3hdVOJbjSLwzvv0CER54ongCxQgskdJY7OpXjERSxDC2FYYvyXE6E3
         kRahxkmAqC244bQqCrzkmsUxihZT34cUSeH1B3IFqh6LQB6yvEVSSshx2+Cp2rHHredg
         HfiuVW/yvhO1bC+xZOT+HLS7dv/V7vYxMKZH/ZgRfarA4Pmk6JFd2BaUIDNJdJ63dYkD
         nt4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797742114; x=1798346914;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mYXMoLx2ArENo9348hfL8k/5Fz+p43UwZatnmlH5ofI=;
        b=aUo1yVyUyTGe4Pjd7QV98qwWEiVVPmJNnU6tHGUKA99nEsE47oyw6DU+WZHQ4NxQfE
         6D7OuueUJPoIromcaC8J1zQqvlrXaX5mk9XH08E5o2SzHAxN00l+3ap23x49/1l1kWfp
         X+fe5rqPs6JXJTLUyslJyGgTSyYDAxVMB6zZ/p+/cAVQMPwPVAcQqEL00/F40rbEcZQK
         gEoUWRMcslUq/h3C90qxDxfMpCIzukGI4R/p+ttaWmnITTZqmFqhun0txJ5y8ZB2wAFH
         RcSSVkkRiBdChUE62Z4iIS0InROuJnavPBnnZkiKjbvc4KPvSPr7OEbTGa+EfhnarSid
         K5iw==
X-Forwarded-Encrypted: i=1; AL+hErH2ezmXtc3l/cbodtnBZ/Hx3WCKeQTq5ao0A6i1mn0kz41nJ8rH6gNSdqqlhdlHm+6EuJsAxuI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/KhwKL2+Gm2EHf6kP2Wof9QjnbD4DxSnrd3iK2CNMNCJv6+n1
	DH2aygKI/CKRG4Tc1k97wwwK7316+FfVxYEdv5vzdk1JmEPduloCMC2G7ktiH2vdkXECgA3/Ynv
	RgFdN6PD5BQtXTqm5DbACsvNGfRkPcnk=
X-Gm-Gg: AZFdTZdOb9xG/aiULmUPJA9LXv6icmmUiqwyZO+Z95MkJPBnKgYF0G2OxCjtzrbNxwY
	R4UuKXcN6ncPJODIvHv5DraNepS+wv87TjuxIOoLUnJa8o8fO9inQAZR4mXXoelmwxZkB6DaeWr
	/7Jqspo3HW4wXwiYFSmh3eAMcBUJns2/EF1HnPH4D+sw2zqa6Rd3cUpJdU+2emlfx1aU9V+RGgC
	wuOq9ztHQUzW/ZAoChglUb2s2E6TuykL96EQ5/u1X/EfextuuovSx0arK+lzOPotEA8iCOXiteH
	pJse3Rf+gsvcZXLiTUKESmm+e/cLtR77yU+9EYFE2Hs8ydIUrxTzRO1YeW88HikTE/ePYUKXPVL
	VgBkmWy8fUHLblxMUv/olAejDqderEREjjaMdQ5EPKA99imBIAY9aMOr2f5VBdchjzqowK77UB2
	64TJJn
X-Received: by 2002:a05:7301:2f9b:b0:387:1be3:2c1b with SMTP id
 5a478bee46e88-38a9a04596dmr5149339eec.15.1797742114213; Sat, 19 Dec 2026
 20:48:34 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 19 Dec 2026 22:48:33 -0600
From: Hanyang Zhou <justiceupholdyqm@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 22:48:33 -0600
X-Gm-Features: Aa3M54pTFUa24UFCIUz_gwT_Uf_41KPMzTe-ttqFGmqhjXDrTk1lSVF3htkMy6I
Message-ID: <CA+TLk-4gFjSZEWAb9qhrpc9G=eio+-io-CD+PCgdzU3AHe=k3Q@mail.gmail.com>
Subject: [PATCH net-next v3] net: dsa: mv88e6xxx: size ATU snapshot buffer and
 region by num_macs
To: Andrew Lunn <andrew@lunn.ch>, Florian Fainelli <f.fainelli@gmail.com>, 
	Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Luke Howard <lukeh@padl.com>
Content-Type: text/plain; charset="UTF-8"

From: Luke Howard <lukeh@padl.com>

The ATU devlink region and its snapshot buffer are both sized by the
number of forwarding databases, but the ATU can hold up to
mv88e6xxx_num_macs() entries (which is 8192 on the 6352 series).

Fixes: bfb255428966 ("net: dsa: mv88e6xxx: Add devlink regions")
Assisted-by: Claude:claude-opus-4-8
Signed-off-by: Luke Howard <lukeh@padl.com>
Signed-off-by: Hanyang Zhou <justiceupholdyqm@gmail.com>
---
v3: regenerated so the patch survives mail transport intact (the v2 copy
    arrived with the leading space stripped from blank context lines, which
    is why it did not apply). The base blob is still 124f986 and the change
    is byte-identical to v2; there is no code change in this revision.
    Added the discovery/testing information requested by the patchwork bot.

v2: repost of patch 16/17 of the July 2026 series

    https://lists.openwall.net/netdev/2026/07/03/134

    Rebased; no functional change. Reposted with the original author's
    permission.

On discovery and testing (requested by netdev-bot):

 - How found: manual code inspection of the mv88e6xxx devlink region code
   while reviewing the July 2026 series. The fix was written by Luke
   Howard; I helped with the rebase and repost.
 - Triggered: no. I do not have mv88e6xxx hardware to test with, so this is
   a code-level fix. The mismatch is static: the region is created with
   num_databases * sizeof(entry) bytes and the snapshot buffer is allocated
   with the same count, while an ATU database can hold num_macs() entries,
   so a region access beyond the FDB count walks past the allocation.
 - No stack traces or kernel messages to include.

 drivers/net/dsa/mv88e6xxx/devlink.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/dsa/mv88e6xxx/devlink.c
b/drivers/net/dsa/mv88e6xxx/devlink.c
index 124f986..add1811 100644
--- a/drivers/net/dsa/mv88e6xxx/devlink.c
+++ b/drivers/net/dsa/mv88e6xxx/devlink.c
@@ -380,7 +380,7 @@ static int mv88e6xxx_region_atu_snapshot(struct devlink *dl,
 	int fid = -1, err = 0, count = 0;

 	table = kzalloc_objs(struct mv88e6xxx_devlink_atu_entry,
-			     mv88e6xxx_num_databases(chip));
+			     mv88e6xxx_num_macs(chip));
 	if (!table)
 		return -ENOMEM;

@@ -776,7 +776,7 @@ int mv88e6xxx_setup_devlink_regions_global(struct
dsa_switch *ds)

 		switch (i) {
 		case MV88E6XXX_REGION_ATU:
-			size = mv88e6xxx_num_databases(chip) *
+			size = mv88e6xxx_num_macs(chip) *
 				sizeof(struct mv88e6xxx_devlink_atu_entry);
 			break;
 		case MV88E6XXX_REGION_VTU:
