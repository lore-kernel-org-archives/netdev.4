Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922488;
	b=mcWS2xalMGLsuQm3EMtwrcVKJRhjYvXsAigLJBclnQyvw6jXTah6QrDFtqqagj/8Kb+Q
	 HjCpHoDc1Hj/JNLNf4uQMyzuK9exJrFTjpxuIbR5OdiQ3jdmZ5dD+D3ubEBsiC42xInfl
	 aGKuRtZoI2Ba1f/zyRwUtCwOe1jhzw2LULk02gnKXXeZbviBwcJDe8Ax11yBRLAVRUbrm
	 c45ZO4sNjrI6/3hNdy4X3fgtEONMmwoRzrrlfBT9cqN9Z9FHl3RT+0LgMWNl1Z+/CU9+G
	 IdP+5te83durZkq8/MMykowQU83mqDHILaNOFC20nF2J7/jZY7GeAMo6Puhl4AFj4eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FPvZow/gN3BeN23GFY7vyW4y4oxE/NHstA2jSXcyHTE=;
	b=hsRxhtEMnBYV7Vu5nknoviXcZ3QDVb1P2sRhLpSN53uH51SI0dSGUAHC8YyRLDlhvCby
	 PIDZmLHLGw/G0OS+p2m3OeRpAl+zfiZk9Xqj8pDR98APplnE1UxHCaTeERzknan9rl2ei
	 6kZAjVM8B0x17hgDzVNXawqeRflrLcby2dM904+nhvkLjV72rws7sWR6UJ+xg+goeaeK/
	 8PkHtx/HzBqsS8IiW9eMDw7E+87yDsxVQTS49J23WGiOlzRqKCiGw8iBdBexV2IlnEqUH
	 1levn46nQMhYWZOfYhGsQgaGP5ieRryTXJ1KapcxeYZkLVffAJJyXPwMNZ+n3FnuOQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DO0Euh2l;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62595606A32F
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 17:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62595606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DO0Euh2l
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386d1859e1cso1003495eec.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:08:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796922487; x=1797527287; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FPvZow/gN3BeN23GFY7vyW4y4oxE/NHstA2jSXcyHTE=;
        b=DO0Euh2lF3IwNBX4gcpFW13jcsBZdpOo0xHbZTLqJXGp4X1eJEqqYK32AaMwptagTg
         o3yzeplKzPDWhxOLbxcQRyNgaXwT2UVCWq4UTLfIgtGP6FX0cu+y0bGJ3RCQ1CdT5Pa3
         Kv0beQKRzcmvvjabBE7KzeS9N2XxvL85U++lWjPbYv12+DTHqF+QgAV9/QpvsFkDP1Xc
         pSmFFV6/68WBKOwG+teSEHFafZHs1Ew3ZhF5urBR51Oiifm/gAO0wBdzEoYYLyTDTbnt
         PsdwJ2cpXqz+NqRVgI6Yov/MNXhcVNRM3KqiMm2ZC7gWV335Y7ltjrYNkS4V89Fux6Oo
         Z8EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922487; x=1797527287;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FPvZow/gN3BeN23GFY7vyW4y4oxE/NHstA2jSXcyHTE=;
        b=CAcUvtaTskA9IwRz7WC45p+hvHz74wjBNsL1IGT4Lv8JOr77CJB8gdtnx1RQkiiS/r
         HfPJk6an25IKehO/qyp7FPPgsh2Zoozl2QE1Ld42RYtvabKm7eukCReteX/7HpclrJmi
         xyIQZUUPlJydKentmu1d2EaFTW4D4ozXMkblSgm35hc1hgm0aaA4MjeMwPZ2bAiwLUpT
         gaUW/O2qujyqfvDfbsZA7jPli7uLHUzHZZIpD3UUH2xrAqBW5EOS3ISdTPMxp55tgJEO
         27D8KuXrNE36xpZx6agh206pGWmXzKHotkjIje5lh6yNtI2jMlujgUxCbmjgpo2VoFq5
         Yt0g==
X-Gm-Message-State: AB4q+uGs5j6aFzPNl3JmiMNDytLVXHVJoxn28nYIcyioaJhsjHthQPD2
	KqLxOr92LJuWRvidiuMfPh8bE+jkCKotxy3OZWqmzUrrxh1saD2Cot5v2d42JSzhcGM=
X-Gm-Gg: AZFdTZcV61QGH7dbiLPkR3lFm1hSF/pwtcUGvFaznQLYNHD6q+Zyg40rtP5ig5bk4wb
	uSQdR0pUjebTH63r4yFKgFr+zqverVpN3YyICf+b+3HGDOlrVUE5LmIeXbKMsV3QiCXaogKRri6
	f7hIhAtow88YdGn4jG4Sgm0eO/EnAxaROtSJynXdF6xeeGR3GBwYssRTNlJ+dVACIYNRYeZs1nJ
	DCDfhnoxvWsQbq1t/TutRikszvbkG2/BO1wJTPyZi4TA3Pe0vZrVxH1bq1S7o9lgiTWxZf21Su9
	g9UoGv/QQhdGpyRHZz/5OC2g6W7yAglRe6mIbIB9b11HpcWnIrBw7fleo6FsEIgK15+syHjDf3n
	3yXw4n/BLqiq1JCPr5aEpJh0xwmyWJ6PR626LHJzdO0kJhk2V8ORisqIpm34qQGufps9JHcQ1pa
	+ahOB9OVJUjUvV37yNTfOcI2C8DSWpJuE+MNt3StEx0upRUu1rZt8ooUFY/RTTOUj2AOcdBMOI+
	L82JJEfY5QtPuEQHg4XFe815hvuLKsXC282pWvB9oGvgRraOB6ZDU3C5IihGBc6uFTDQWtvBNUD
	puBjkA9KPa/BxrxUecp/QkeIe4FVPT3oCDU743oFSZ8KOBm+tLvA9jArcWw6p+7kUn3V1+svsQ9
	UVdzFkwQhWznr+/EJ28VPuj58bnW56b2hl8hvg9ZvlfkFsbqtELBVtm7tAA2TlLk/Ia70lsTtMa
	4MWjQv/2TB6MTSskam9g==
X-Received: by 2002:a05:7301:705:b0:382:75b5:e77 with SMTP id 5a478bee46e88-389ccc14b82mr2876274eec.25.1796922487213;
        Thu, 10 Dec 2026 09:08:07 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc5d03sm19996419eec.25.2026.12.10.09.08.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 09:08:04 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev@vger.kernel.org
Cc: richardcochran@gmail.com,
	vadim.fedorenko@linux.dev,
	andrew+netdev@lunn.ch,
	horms@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	jiri@resnulli.us,
	arkadiusz.kubalewski@intel.com,
	milena.olech@intel.com
Subject: [PATCH net v9 2/8] ptp: ocp: program the encoded DPLL frequency selector
Date: Thu, 10 Dec 2026 09:07:52 -0800
Message-ID: <20261210170758.5783-3-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210170758.5783-1-ahmadexp@gmail.com>
References: <20261210170758.5783-1-ahmadexp@gmail.com>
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

The DPLL frequency setter passes the selector's array index to the
SMA accessor. The index is not the selector's register encoding.
Pass the encoded value from the table on input and output.

This discrepancy is visible by comparing the table to the setter.
Tested with the driver callback and modeled register operations,
checking the value written by the FB and ART table paths.

Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index c5eaa014190c8..a7f6a99dbd2c3 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -5906,7 +5906,8 @@ static int ptp_ocp_dpll_frequency_set(const struct dpll_pin *pin,
 	for (i = 0; tbl[i].name; i++) {
 		if (tbl[i].frequency != frequency)
 			continue;
-		err = ptp_ocp_sma_store_val(bp, i, sma->mode, sma_nr + 1);
+		err = ptp_ocp_sma_store_val(bp, tbl[i].value, sma->mode,
+					    sma_nr + 1);
 		break;
 	}
 unlock:
