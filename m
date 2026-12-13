Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203133;
	b=vrNkOzkY4tb8svlq60OL7HAMRzhuhJUHoKkD+GBWb6W1HaY7W5ZXIP80Cba9g1CZrmYE
	 DnXP2b0CI3ooMR2zpDc6E1NAOp0h9I5CQsTAwO5ZEg7RwNh3FVmtUUSP/as40GF8OmcBX
	 HTTOxCHc7mMAcBy3ZsjWqw4qMdXOpS4+grLD/nsJjSEniBdx1mDII5MDwTv9BTDJy+yZA
	 uX7LhGRfNmQyclNWj0aiTClmXIr1JpxnPEoUchjpLI+Nt+MjZv4rwWdW6XX+oUA+QHahd
	 K2ocFpzWl5L/KFq3LdEdg8Tzr2CT9VflsQg17GCZCXKKoghUilbkVgs43w5P24cGExQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3vGgDP13p2MgHeS29YbWrnzich8S7K3fyCN5CAk7vdo=;
	b=YH5ILNiOZLfVAemzwoEVZHi52iP8e/rUHp+pC+tjzTZWZ0M8W+8/P+oDkszAagY/3qoP
	 5fKEWf6fw5iPq88gQ9FHM707re2jv4DKGCFo4gKMwvJ2j/TAG4EVHpm+s74ROht8cHF7d
	 t8sbHQPwJhWL86sgR6lKsnVn7ardTiPLKlz4hW3IkNFkwIoU35u6RrOITxqU8xKTLo3mO
	 nphdu22MiFprPCnV0eXwrd8KyQZwERKYP07v4yjLe8a27cZgJtsL93/A0LiEArSFSyX/b
	 fiUgNkhT7s/y59N+nez5CJDeK2KRQHiP9yyGiJfRDBri3TSBzAr8jWMENfFAhOjb3SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T/c2Rjsj";
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8BBD606A330
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8BBD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T/c2Rjsj
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b589050416so3707486c88.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203132; x=1797807932; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3vGgDP13p2MgHeS29YbWrnzich8S7K3fyCN5CAk7vdo=;
        b=T/c2Rjsjt0nilkejZcCvcWp919UPgv+14gZgovN4iVsG6/1yLq3YdYR8IL1wdS0Vst
         Y3Qdm7EuzbQlanVSbfvqSqEdYUXQfnHLOxCPm5n1lw9r9zfuvFNIxzyScMeByK09v4rG
         IBvMoPGKy7/MDuq00mAHWyFYfhExG/QcNh7YjcFeENU2IvYdcuHFRGaERygU2xR7wjBn
         cGmkl3TWUW9p1LnjbSDUqw+rFEIrFGeo+nY5wphb3N1zuoIefGFqaAURfkCL1o9G965c
         eldYCzzs8TUflm93vApVCcve9g06cIr5xuNmvreUQIM9duElX/v+rS18y0oRG+CNNHVA
         Dq2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203132; x=1797807932;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3vGgDP13p2MgHeS29YbWrnzich8S7K3fyCN5CAk7vdo=;
        b=0PRD2QbVJxJNqm4G9K/cLBLtaSUgvkku7uK5DHVVYjdqcf4Uinq8RAs7t6mHA+UqIs
         M/0fO9sIpLv2snZCuzBzVuzkRsKDwVEnJSWUaU2wAHf+e7MvlAU+agb7d8c0/+k+wHL+
         dtTAu+bycfapryQZgolYu6CvDLoxGZT+D+0NnwSMn2WqdDdi2lfKn/buaebsJs4M+OZp
         dUbYEPShTYHCsnyuThKxKX+AuZGKlLQpxGFZMh0ABzSigFEkUqivZAqGyT9uzKHCntor
         KtJi5DVd2G/HBb+X0TofRRaHVHcBTa7GRJEqEI1K9Is5JnTKecCA6Qw74sNILCBXqpp8
         g5eA==
X-Gm-Message-State: APuU4Z+VcnYjVm36WvIiau4cMHthBQPw3CDtRWIoFm21JQm1gE2LZMAe
	ZatanebxRaud4BDQSnLtfADCX1jFrC71P1uZiAT2IFSeOVFZHRMB5PauOsybbw==
X-Gm-Gg: AZFdTZe2khU1zrOMI191D08UUxYikur2fGKbgpdXppj88vA5P1eBbWNQuEAI1h11e5D
	ImSPJVvdk3BHVNAtLJ+bi6lPMYPn2+eIDDD4t+rn39vBbe9lqwNvJSMnXCaKaMyEnCjPHmZIwyE
	Ai44e927Gvo9AjkwfpadYCPAJvR//kRUJuJDbXw2V+CutJHlKYglMfteieyCEfuDsb7714LHcgd
	v4U9jjSoWB6zHALxCneyfpQiGNRi2zwVYbDJOArU1gLSaFwDVl3VrmtZUxnz2puzJ2OpAQ7CjZv
	DpIkRtgN9RsZUPNhB+BRP8/HLUl43lds2/SXobS+rZGAseIDzcIxIwh+NqohkLBeUSvGEiekA/p
	qTp24Bo/7Fw0KU9Dxns5CcrRVOUR4S3Vn36N6hNeUWlD96y9oDz2ajLg9MBpBi3RbRTF2MGu0Bb
	n0zPDuVYkFdsb5VBeusWSc7FSW+LN/5pZzToja8Srs2wAOp96h6EeU3pAi6dSToy4QMNqFvVSVP
	Z7wkxC6kFDszZcgvaiA6lKCwnQIPRrUlk1A/K9RyQkSa31qGyKh4i58U/unnLNPWoqxKS9N3M5H
	rtxkRZsplKMTKGEs+2P9E0CSndnT1Yedno4n7p48GCunuuVyHyFGQPZYs4ng+Oj34JAzHHXdJl3
	4vUBtPCOOJZ9uK/FxL1cGXwKXU78OYGNdIcWaK526OygtAA==
X-Received: by 2002:a05:701b:4206:10b0:1b5:94b9:2c90 with SMTP id a92af1059eb24-1b625344157mr3176851c88.27.1797203131902;
        Sun, 13 Dec 2026 15:05:31 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:f1fd:eb00:2fcf:8370])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622149410sm17902188c88.10.2026.12.13.15.05.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:05:31 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 02/15] ip: vti: keep the tunnel's device on change
Date: Sun, 13 Dec 2026 15:05:16 -0800
Message-ID: <20261213230529.2107201-3-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
References: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

"ip link change ... type vti" reads the tunnel's current options first,
and reads the bound device's ifindex with rta_getattr_u8(). An ifindex
above 255 is truncated and sent back, so a change of any other option
moves the tunnel to another device, or to none:

  # ip link add d0 index 257 type dummy
  # ip link add v0 type vti local 192.0.2.1 remote 192.0.2.2 key 5 dev d0
  # ip link change v0 type vti ikey 6
  # ip -d link show v0

The tunnel is now bound to lo (ifindex 1). vti6 does the same.

IFLA_VTI_LINK is a u32. Read it as one.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
Before, with the device at ifindex 256 or 65536 the tunnel is left with
no device, at 257 it moves to lo, and at 2147483647 it is shown as
"dev if255". Now it stays where it was. An ifindex up to 255, a tunnel
with no device and "change ... dev OTHER" work as before.

 ip/link_vti.c  | 2 +-
 ip/link_vti6.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/ip/link_vti.c b/ip/link_vti.c
index 2106a9d2..c596e664 100644
--- a/ip/link_vti.c
+++ b/ip/link_vti.c
@@ -101,7 +101,7 @@ static int vti_parse_opt(struct link_util *lu, int argc, char **argv,
 			okey = rta_getattr_u32(vtiinfo[IFLA_VTI_OKEY]);
 
 		if (vtiinfo[IFLA_VTI_LINK])
-			link = rta_getattr_u8(vtiinfo[IFLA_VTI_LINK]);
+			link = rta_getattr_u32(vtiinfo[IFLA_VTI_LINK]);
 
 		if (vtiinfo[IFLA_VTI_FWMARK])
 			fwmark = rta_getattr_u32(vtiinfo[IFLA_VTI_FWMARK]);
diff --git a/ip/link_vti6.c b/ip/link_vti6.c
index 7362f336..f2124737 100644
--- a/ip/link_vti6.c
+++ b/ip/link_vti6.c
@@ -103,7 +103,7 @@ static int vti6_parse_opt(struct link_util *lu, int argc, char **argv,
 			okey = rta_getattr_u32(vtiinfo[IFLA_VTI_OKEY]);
 
 		if (vtiinfo[IFLA_VTI_LINK])
-			link = rta_getattr_u8(vtiinfo[IFLA_VTI_LINK]);
+			link = rta_getattr_u32(vtiinfo[IFLA_VTI_LINK]);
 
 		if (vtiinfo[IFLA_VTI_FWMARK])
 			fwmark = rta_getattr_u32(vtiinfo[IFLA_VTI_FWMARK]);
-- 
2.56.0

