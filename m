Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798178239;
	b=BvUCxM/YffKz4eWtkrG6thZn/boGsjumGHTM+CdPGF4u/2lYl/r6r/Hd0Vp+w/T3Q1iY
	 hGFcTfZR0jZJlsakzfPmGHskxQo/YHc/SHjB7jB1ISfVQSUnYILnr8P1RytqtzJNcFvnp
	 ChAhSkDw+DBqMdhA5XWyNSqImhgxbFdWQv9amv9OVXBy4p0TvVjA4PTWJ0N17V/Wc4d10
	 072yfGEPF8iMMyVKB0m1gs8N8zVDvv2sAj7nJ1R6GK1B1OYEyOOW9RbZFq7ElRmxLIOrY
	 E/pQUFZnQkFMCJscjsWvjQgEtxCG58SO1fKZ5wKXCpBGn5rVyG41wSddkAzFR0KoSRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798178239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=nLPpfkESy351mWai+qfqMD0kyoARR/J69FjgEq6c63I=;
	b=r5S5cOcGaiS1ADtQhpFai8GRF4RiK4cmI2ss7VsDV5aGIb/dEQYoN5xm75mXHJaksiBQ
	 XCSnzLUga65qz3ck+AJRyN2mtHEs8m2U82wtlriBzKlRcf8Ue/IUtQwWJV0umDxgVAFQ2
	 G8gOaRB3yPNpuwVAZR1ZbFD7iAzw8sDtrP8FqvWfmA6XqXzksOCqeWeNTSGYU4a9j2grq
	 o4l6LYvW6ebh7wGBvrsOGkwD/16jYyT3yXnrCQBMsmhJt/QPBxyJK6TmvUp7Nktl/dybq
	 qNjaUnVEd3QfMVp+HEtWJEYBJzk259GmFZ7i36tr+cFN0x8yYqmeDfSFmWHLNb862dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cou8Cahd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115C8606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 05:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 115C8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cou8Cahd
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38aa42d64daso5468158eec.0
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 21:57:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798178238; cv=none;
        d=google.com; s=arc-20260327;
        b=jT8tMtKz/YVPyHGQhrjfPRhxx73+c8yP0+96wG1Kb2rZS5jfvknIbndw5poyfe5Dnu
         VY2aiRbFuvkUt58QtB68bgkK0MKd/PU0jTMfViyDDK9pQJrVLKzg+LeSv5PyCTiJJSnn
         S+l2//+LPXGzAgPp004+ODdIGg6bHLngZX7ES5Bm3zE5FS74D5PKHESKlniLibKTAvoA
         SqNxr8QEiLYLw5nxPL3/SzsllU8fWiMp3dsI0/Q1PsNPK4sdsz01wceiszX9kzo3DioS
         UIpIFoa6+mII1hSI/idr+iS5xJo0V4m8gtiBGZlrtjHxY7u0Y4uLos8XZQGqcL5SNUmy
         OPhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=nLPpfkESy351mWai+qfqMD0kyoARR/J69FjgEq6c63I=;
        fh=WP2JeUDSQLRbvI0PRONFTXCPXKP9CeJ8wkIYAPODL1I=;
        b=WSXWSFl+68349jxkn9aBgReB0QB0e5zFkyc/gIU8Qt4XLZQifS4ISHdUUh08uA42HG
         oIvT9jy6Ls7pm49W04OeXPsyp/jIFX3H3jC3sPhaembX8/ClJkdiM87i5UUgLaQGcNZm
         vLp51rsuYUDWcpuguR/GOj2LjD9PbgKPsghQarEqM2CKr0+ub2ccdSwCff1Zj1kYFNh8
         dcoc5xnncWEd6KIlVUomHDxTkoljbi666ssob8+mP/WT0JXPbhYF5XS91TyfKNcQ6/Ns
         kZC46UQiMv2YUQGioz9mhSPcHEt8G21BXgBfvKz8NTvuBstqkvvKw3MdEo5NYgOAgd3W
         Hikw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798178238; x=1798783038; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nLPpfkESy351mWai+qfqMD0kyoARR/J69FjgEq6c63I=;
        b=Cou8CahdUGJGL3gi/RoO4ZJVplaRyhkm5iLb4+3RVxcKzucKDE6S8zi2uqQ2HZzv5X
         L+bzkrYvT7ASMVZnSxrh8cbDpt2WpgsD3RQhcbuTi17m7ysam9kdievrWWYkRmX7J3f+
         p5c1MepFCEO9xCjlQfrxH0NHejVczxLWixOrTf45O8An3dBsPM5m4ks8H211E5aOXDzf
         G5a4Eyw39a8xxKIFnAm9c+ZW1zGlEVVbmqQ3cDZA94rb57WlGL5U0WdCr1pXyDq/E6d4
         kbP5sHRX+J8XSup54pJA2dty/ImGNamYEDol78JH38bk66M9na6BskwbgXkG5Y92NNMg
         U2oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798178238; x=1798783038;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nLPpfkESy351mWai+qfqMD0kyoARR/J69FjgEq6c63I=;
        b=Z4BdpO2LoF6RzGlv8WI7fMMDMNh4ASXhOpjru50+JtmdIQ8x2RmeH/V6hZgj0rrVMh
         9CqRIJq6SpMCYLPA52dTEBSRewB+a4RVoNa/CNzap6C2WAyn1uKKcMOfWFMwTp49NIHu
         jTu/LC8bp3bgrUj/opTAKHXhG12WZibTieGSXHoOFmMVrjfqMNQJd0YuScv5Ro8Oj2W0
         K5uBdltgv8Wd0YEzWDs46bqEmZqVRmSjlHAuYl5ey/JiB3AEl1jTbdZSkZ+er/I+b1Cg
         VtnFMaouPnn86yDgrLPyb44/fuNVzT+aYbT/ByTe3oqHAop8txNGvjY7OKtOoMoMA/4e
         qatQ==
X-Forwarded-Encrypted: i=1; AL+hErHwDPuoMP0I/Y2Mf8K+oPK4kYUxMZsniQtjnVaVg+b2rVOwYXjMqYcGzXTXR8JejbD1kcNnnh4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHhpsEbBFym6I/8eN8H2Z051CXtWTc4QRk0yN2vmI9cJjbogSz
	8/T52n3hakfmS23JGs1hu92MdF2FBSplWGOK/ThxyDJY/XVczRBu8RTjSk1zTgfCDtaZZgo7XLq
	iJkmssKwM2Rg59ty9WN0d/ukK79TiA6g=
X-Gm-Gg: AZFdTZch00/Be6sCnwUGuKAyLnQ2vhkkPvLDi3bSiosv5uwe9AQLkbEd8QRLSStMmDd
	d8VD4CwMF+ioX5O8uj7zaISHy5zpUViQ9hOd5yyZrehxym5aR/8xitcE/WSK5b0owo9RGBu4m3Q
	rz1+qrknQnmwVpD2lbN30P/Q8bPChNlq2MsV0RcOPTMUDt4/UIhCL2q4o/Owjx2Pyb99krxVJlO
	yA6KjIv30B9yqPapeym6kmBwOLm4n1M1LgZTG2ceN1t3Xle7/EyAJ6SnnEvDWp8UPbh1tYkFdIy
	x16RwBA3dkwsDuUcGWH3PE2GWzFHNYIvboeJGxCyCKQ5nmW71gK6JeQspNCBGe/BGto/Q7ZLkZ+
	p7WHhj+zGgw4xHOEpdMxx0ZedsARxcSvrCqH2mjRDH87YosyrT1KXvMVZemehVh+uAykalS424d
	kxzhD5
X-Received: by 2002:a05:701a:814c:20b0:1b7:89dd:56da with SMTP id
 a92af1059eb24-1c9b8b32aafmr9636915c88.24.1798178238110; Thu, 24 Dec 2026
 21:57:18 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 24 Dec 2026 23:57:17 -0600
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
Date: Thu, 24 Dec 2026 23:57:17 -0600
X-Gm-Features: Aa3M54odTU1quj3gJ2fk-X-2VfhI9l5RBbfu2LVuKgRbvfToygMUrMUGrzruBvw
Message-ID: <CA+TLk-7ct9inR6RE1SGtJcsO23EG1s5uBphzZP36r=trMGr9pA@mail.gmail.com>
Subject: [PATCH net-next v4] net: dsa: mv88e6xxx: size ATU snapshot buffer and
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
v4: resend; no code change.  The copy that reached patchwork was
    line-wrapped at 80 columns: long diff lines were split and the
    blank context lines lost their leading space, so it could not
    apply.  Following Andrew's suggestion I sent this revision to
    myself, fetched the delivered copy and ran git apply; it is clean
    against the current net-next devlink.c.  The body is now
    base64-encoded, which survives the round trip byte for byte.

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
