Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797652884;
	b=DHrso96Ktvus95ZfFywl8lFDJ54vot+9jCaygCdmXl9JA1B1E0TJXxtt9CbrM4WByydH
	 LFTNHjCRcfEoZLs1sSavlfikLKbRbJ2OZIPtPMg29Hcahfy6gkl8Iktb/E1BXXeluchhj
	 OK/U877tVJl8CzP4dkGFK0fS7kBsoCJBfPt2u60WJHsTxba3RCkfn5rFETDE6SH8V3Bgc
	 4lXEo3sAaI5hGAvmQRaqkM/TO53e8LuccrFOeg07wEWfZ6LunACGALnSDlH8joiTDzwn+
	 YRmmnQJwRvpRC0S+38OvmRL/IYVywQ4bbE4uvs28TROiEOugqV0UFMaqnNJvq4b8OBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797652884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=4YmnxC+cJvxdy0TN17GDXvRaR3kHasLwKe8LfeGbWvk=;
	b=sWWD4+t6U2uDvWEi/z+QppKbpGG/iqmeClsSqF0O6IswGSmFjQDNE7v5ETncfEv1AunJ
	 Mhcg0nDFDQDLY6KbRQ9DqZHsF3rpLbRkx7swAsKPRhk68UrD667lZQUCIgTgYZC5J588c
	 /d/OFzar6l+iNBq4SciFmCcPT/CELow5HQ589g0rWM+SPb9/AlLWeZpVsFxhTCRptYFM0
	 4E6R7UGSo7Av+sUpyH3Bkmbo8d2VcV93XBo53MNOp2Jy+D38INfROhpuDHfXdjQje3uL9
	 3H/gFfT8H/Pafh3ez99Kz13z4nzl2xIEBzY77rT99whUl6ibdVShFjM+s7s45aEZQfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I1DVgZPk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6824F606A32D
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 04:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6824F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I1DVgZPk
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3433092c88.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:01:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797652883; cv=none;
        d=google.com; s=arc-20260327;
        b=UKV67WH7MvH71VaVRTgSYKR8Wil8DQL2idSn2pQOb8f8r5Fng3Nxe3/wzG3x8U53GF
         XTcJURetnosa8/NCqIGcS5aI+yhPykd0e0xojMAJ2W2eOOMLb/oHImkdU1c7aMjSAlnK
         b6+VRjzaYE1Wx6zp9zNSaHEYOJTa7IQzJsza39it4D6ZPbECq1QiZXXIun0eza1VwX3S
         oqMw+jmPFC5EBKrmmu5oEiuQ+cTSHrdEEkUpjOD/mHLPYFjL7Y8LfE+J/PHNVP/EYh3R
         F5O29V92VAxeH94ZvzD0A6d2lslCLqkM6uubowMXCkYTimb+aEXLUUK6vLssJbJ2i5be
         x3QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=4YmnxC+cJvxdy0TN17GDXvRaR3kHasLwKe8LfeGbWvk=;
        fh=aclUy1IQZMlkRryqZCA2lLvg01KDzG2OXIJdvDnN9Sc=;
        b=dG0ApQ7VMMiR8qL2AIKI9WVYE/nvgOHnYXn8ZSK7/h9zqhs67oI69nvc8PuUumX7tJ
         Rk0bOLyTzIUhnRWeTnYwRlJ7zcHOdCBI/FgLtXw8Q0tdxTWmqqhd+EZB+epxvHmcPhkg
         g9G/bs78DbxN2LMGHp9VHuY4w1pXNLWaFsHNimlsLwPmQC0VVjeen5hhcCY/NgDGUpen
         H2rWlmZXJ4c50XH61G6OL9FCkYsYPPvHOVUuiirILqObSJE0EPSgjNMyIZdMMTJmP9yP
         HOnNjZLj40OGqu3tL447a+jSokI4CranFpTBYuI2QMHLVsomf7kdpAGHQdhy1tqlZGtV
         1CwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797652883; x=1798257683; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4YmnxC+cJvxdy0TN17GDXvRaR3kHasLwKe8LfeGbWvk=;
        b=I1DVgZPk2K5Pqp/LXBzaAF/iZf4ya5zNlnlCQtEOKRI3gRtNKeYt6M33TKLknkz015
         1s/pgV2zcf+px+nhvqCDRAW++It83+0431VjejSO2NCLGCY68VJjxUWdTB0/dSLOBSlO
         VvOQJGjKpdb+8Z7GWzGoPlt6Y0dv7gycGVEehoJljq3B8WhlWLRBCo5/gqh1LaLiigee
         2wuBy5ZId2ChUdAgZGHdsvVckTcpINbO0DXMGJGeqpKF/GnIVKymltZ5Z0yb82Cj3mZR
         l+mvA9nwr7exF8zPPdRCrQ4ui1dsh6voweAGAENmDl4X9ABmXSjcVtlSbxJhZMAAk9zz
         qZ5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797652883; x=1798257683;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4YmnxC+cJvxdy0TN17GDXvRaR3kHasLwKe8LfeGbWvk=;
        b=eXPXNS21LSqVdsZNfcYAY9Z220OHmqZX12bjiUPmttpNljGwaxKNxynB0qMclHYTu+
         2cnkMhjaxYo+eInJkI+WGx2XOZoRv/t4hCxoiuGrXB6XtryDyZireLiKWFHuzPpQFn1k
         nwIRY3bkZRAU5zJMvIlAzBIay89d/Ug4JwK8OSOYWZImy42VW2Un1LK9kpZ10hrnKlPM
         QK8VK++DhSgqNJqI+9li/tKbvDeV3+aVcY5V1Zk/EmHh18KfcBrFAeMxTWxUlsiQgnxE
         ZtjYNoTZfxi9Zv3snSR741aUZS/s1bzGWUyRcoQV970Iw3ORu1q6BO6wJl8FvgMxihli
         G4iQ==
X-Forwarded-Encrypted: i=1; AL+hErFeb+d4hO38aCTSsf7rrG6YXwBN3qdKSPXFOetL1yn2A+RmfmDXA++W2eF7TLSEsL4zyl9Igsw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMfu2297pMQt3KkhyRpSpYFoC0dXPjH9erjwLleu+5fWISlc0Y
	HbmMKyeAnSXJ9RwSzjY6YEM0/7SvJzZfJNSA1suT+0MOJVru03GK002NC1O390p3O1XtUyl1aBQ
	rq/im/dCYgPpLWDxnNFrFVz0FjMroUpQ=
X-Gm-Gg: AZFdTZe0q8VIxxo2THqNsjvZkWihA82wDfQynz49lalS2XTPZ0reb+K0eQkBOaoTeMQ
	bw9CJ4U6g9jV2F+KTYgtbJkRYdEEMGCIho3JXNS8f+IwEU3KBfAjfw0lK3ylYIFJzXbpJDYewoo
	im6nA8BciqiPxqniV/jIKTX91Uge1cw6OkJuNkXPt83oVuEILMZzMZkZKjLsMOFi0iCX5ObRjyG
	6TLNF9qOZ/OcOt82NZ7bloTu4QbiVqGXuTp9VeKnhmsmIjFHDHfumZ3O1gTGQwJTMgPzW1MtSWr
	uAFutU7jaOubErkZrAw3zZBQu9mg0LBHuoTzQjxsrSEgOeOOQE6DoVzsd8W2OyVEmzZf/Vs3XjH
	cYpYZQuXTpaYTpTFZFgZZS+mtN+XRXPJQ+EVSy+FxU/hLH9fsfYvWKfjvngfhBbtcudqYElH5zs
	JjgVM6
X-Received: by 2002:a05:701b:4188:20b0:1b5:481:ff0f with SMTP id
 a92af1059eb24-1c1506b3203mr968345c88.32.1797652883370; Fri, 18 Dec 2026
 20:01:23 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 20:01:23 -0800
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
Date: Fri, 18 Dec 2026 20:01:23 -0800
X-Gm-Features: Aa3M54o0mESAShg6SAlPe1R6nK81a9cG-wDpELKdV1yLY5sbbLMSdWojN8Ba2Uw
Message-ID: <CA+TLk-6LpuYsCkHdUnhPJuL7ZaXKBMGprxWQJU2PgGd61oQkJw@mail.gmail.com>
Subject: [PATCH net-next v2] net: dsa: mv88e6xxx: size ATU snapshot buffer and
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
This is a repost of patch 16/17 of the July 2026 series:

https://lists.openwall.net/netdev/2026/07/03/134

Rebased onto current net-next; no functional change. Reposted with the
original author's permission.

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
