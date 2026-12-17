Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797474960;
	b=MMCqMbEWOrpGDSemZtfHJadnH7DjelOhBn/eB+dNuR68ceMX5k4P2VgVBpG1e45fCbqb
	 jqwO5GoijCJ66fPE3xiIjKa9Kza0IgA+7Bu6Qict346HHTXBJjpJ/3sNsXSA+i26ck3zb
	 mR2a5tURX4hM/GKapnwBZj5uxLNqhqrwHL6PEyurQJGjDsovCC9kjJhZJHRoFASiZHCf5
	 1mY1ISO5valBB/5/Hxp6SrvPH90MAeIshvOsTNOffEA+23DQWiW641PMRLOVLqGQh90BB
	 R+Wq8ZpXFv1IRxO2mnD89VphM4QvBudghDYTmahrT7TZr+0rtn17TkFzKKfeAoa7YvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=/ZCoty5yyRAQUnM/3mqQj3vHCw3pZKWbU762zUnk83o=;
	b=Oh8peKtXh1jgDZGTrwTCzi6ivmajfCTKzIv8uUxOjGPM9icwHzxcvzX/CitLQy0iddqw
	 KhqIsJP/FaTGUTcHL4Wf35ECrs9IVw9T0OVpFkNWFPt8oahLyr8Bh/pdoqrR1iNs/N3Pa
	 W70b48KVjLRs7MHmj993kd2TRY7mcGlwAFmTG9kSccCFstKqM7YZJPKeWDN3F2OoOqc8P
	 M2kNawItJRzmXHpnjG6otFJZzh0LroUBtwUus00VbZAGjDINhC+VKAa6Y9Y2Q/ltSCRgS
	 SiLkmHJyJqtRW7reJusm74wKsIM4dBM1V6uOar4xH1nknHlIfD+nv9fpqcVbMFtuI4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qiKGkGKL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69093606A320
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 02:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69093606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qiKGkGKL
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b589050416so331390c88.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:35:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797474959; cv=none;
        d=google.com; s=arc-20260327;
        b=o6DTJf1Ce3WgNVt2INVg8HfcETpG974JecBj38UiX/itSoIETDTGy43FyIVwUPh8ey
         WGriHqFRMu0IY99hzpLOj4nNgsGgGEEvb1RibFpkTFRTRgemsdUJkfDnsbj8XuNcz3DQ
         C0L94DNc10xNdcKlkHiOWKirFuNtDCCVKyNnjPTTmo01clzBKHkRZZgHlqWeFMVBmPDa
         jIjzcaD/6MZHSUpo5UzeaPigSgSjsGBe2wHBNezFmMjZhOSlsqtSEGLEaDHK6dpELxWd
         5CbidhqvCy+Ga1uukC6Ncy0VGKZObtZ0LTWWYizJfdrbY0Mco/dJ2Kzd9co/gDg5gfCt
         3C9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=/ZCoty5yyRAQUnM/3mqQj3vHCw3pZKWbU762zUnk83o=;
        fh=SG3rzaV2uBA0YhZnmxpnb9l6pqjhjsT43QL806qQOQ0=;
        b=gOZZQ6F7SL11vDsbstc2qbOb8fXsgns9M7x/YmHfUWn4/6bsq864P1I12RUWciMoAW
         8Y/Hb8XRS5ouqNwEMZV1PjjHvf2VhzaysbEWytAJeCDfKpYAUbXl/n94VahaY4C67U74
         63eRwijTtkmhcftifFYLpLt+/koMxCxAgskCyZd+MEdJo1dA3iL2iSpz5SZbBGCTItPW
         7zT5IAq96a5kwVCn+270HZClJlenhO2icEqnrFdVx+7/GOeA0jDku9q0AGsIWHmJ1vnM
         WiWceCtgpU5DhY+WTDqfsPX00XMfOvd/D7M4BrUn1saxB5Vf5JziaoAzajbHMe5KIQ6+
         FQSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474959; x=1798079759; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ZCoty5yyRAQUnM/3mqQj3vHCw3pZKWbU762zUnk83o=;
        b=qiKGkGKLrucBkaglybgh9IhEpbcwPiFeUC3AF3h5xBwqYHWQgSwwnWnzB7GuglxEMQ
         N+gn6It96aL5TWdrVN7CCnf8jkxHIgYISmufZ9zeC7BCmlIcs7sU8SsizEAzC5E0kGPa
         ++EM3Ei/iHJ//iCyohLXW8+gkkrUwtuMz+cYY+6OjtddkOGyanaKUQqjJ0HE/aSmFSWk
         cI2tVRwSYz17dNgvJ9OP8Uza/ipuJoFE5OONVy/pOLwDZHWaqpJy3RPWrnBU24LmRAPO
         c+BSmPoJL9LqIbnJXLCH33IV/yG2+1WspcwIy52OhT8FQQpZrz1ypNPYJW4tezLnYPlC
         jJXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474959; x=1798079759;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/ZCoty5yyRAQUnM/3mqQj3vHCw3pZKWbU762zUnk83o=;
        b=c70q+b4dL1FOfC3oBSJCoCQyz5InPfMKv7C8KAtus0iTEOxeQ6PF52S0uO4O1tSxyn
         yr8fwNOJ6FxjFkZkfxvFd48tWpCCvRzxufukd66d6dSFNky2KN/lGNvntT6yRM/BG46H
         NjIEzqrWZVM4jXu1MxqYAgYhAEd6ZOdtsV6hBWw7igjOlw995sRcCHEd+xCYeGfMLL+b
         DSL/1XTgZE3UHfttMlpwFgjxB4tpGe+ePsSGFY9M/3F6yhl29XbuJPk9exS98LU7/KCr
         qs7LAT7t2OBJXnVui/H2stIOorFMJnalEI1pQbVlod2l+YrQ/rCe/aie+RBabP0Pfa+M
         Yrhg==
X-Gm-Message-State: AB4q+uEsobOrjoAVtSqloCokOiM7wbNZcKQtd927tCgU4x+Eu3AjqWun
	c7ZfvC8uwLSbMkjHEoelKlWyCPZtrf+36S3MzNZbmA3YHNesfy4d3v9ov43id2/yVg0m4uQZtwi
	+Y6v2TUHn07meePB9zJU/5o7U8V4cqGdKlQVG0cw=
X-Gm-Gg: AZFdTZed9W98rzTxiheV3ZTzgruc4ZeNzMAVCqwwIHghAgHtHhCgfQ+eiPXGoarwkSA
	Oi+78f4n6NCxmRNvBqhtYpfySHq1l1fiaQNjhEgYPJbUQN5uJlS1oqN4ipnqolEaQYkpEBq1lMN
	g4iOxJEqq4uJ1f8hoopEFMP+B+CD4i0m0N8P509NyPZcry2T5Gbr2gHhc9AZ+cyDPZPORXvDwvB
	AOMBlT+DnsMilD8hKeXc/1fGkjV3RTmnT8pNKGr+ap++TF3MOMH1+tHAQVQE3HEJT2YIg5pYWix
	sFspwxNWATDTLWOYHvbwH66jf7n5ZK21Ykk1DESFZURg17RRwJoMuse7ib5cqAw/J7EJCOsMvnG
	KIStLihgnmO1QCpntG8aONuUH40dqS41viO2xXLDxQ9M6PFuectmxbgQ3SUoDqzRSIYtSI09Kcd
	f7EbRC
X-Received: by 2002:a05:7022:b151:10b0:1b5:e104:d0e0 with SMTP id
 a92af1059eb24-1bc0bc408d6mr305886c88.28.1797474959092; Wed, 16 Dec 2026
 18:35:59 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 20:35:58 -0600
From: Uphold Justice <justiceupholdyqm@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 20:35:58 -0600
X-Gm-Features: Aa3M54rspExrVy6CMt51nmIft3hdfFdeKRNFuaHXhhSXuvWJqxJHlM85BjsziUc
Message-ID: <CA+TLk-7Ep8k1zeOocsPA_Xn3i+qmx62-nBj5wYQY6TxRMF0-ww@mail.gmail.com>
Subject: [PATCH net] cxgb4: bound the ETHTOOL_GRXCLSRLALL filter walk
To: netdev@vger.kernel.org
Cc: Potnuri Bharat Teja <bharat@chelsio.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

get_rxnfc() collects ETHTOOL_GRXCLSRLALL locations until the
caller-provided array is full.  rule_cnt is the array capacity on
entry, not the number of filters installed in the device.

A caller that asks for more locations than the port has filters can
keep the loop running with RTNL held: cxgb4_ntuple_get_filter()
returns -ERANGE past the filter table, and the loop ignores the error
while the index wraps around.  The command is available to unprivileged
users, so this is a local denial of service on cxgb4 ports.

Walk the filter table once, bounded by nentries, and stop when the
caller's buffer is full.  Return the number of locations found, and
do not dereference a filter table that failed to initialize.

Fixes: 27ee29936443 ("cxgb4: add support to fetch ethtool n-tuple filters")
Cc: stable@vger.kernel.org
Signed-off-by: Hanyang Zhou <JusticeUphold@gmail.com>

---
Compile-tested cxgb4_ethtool.o with GCC 11.4 on a v5.15 source tree.
The patch applies cleanly to net 3caa9b7e43fc and net-next
a53bed0517b2 as of 2026-12-14.  No cxgb4 hardware is available here,
so the hang was verified by code inspection only; hardware validation
is pending.

 drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
@@ -1801,19 +1801,24 @@

 	switch (info->cmd) {
 	case ETHTOOL_GRXCLSRLCNT:
+		if (!adap->ethtool_filters)
+			return -EOPNOTSUPP;
 		info->rule_cnt =
 		       adap->ethtool_filters->port[pi->port_id].in_use;
 		return 0;
 	case ETHTOOL_GRXCLSRULE:
 		return cxgb4_ntuple_get_filter(dev, info, info->fs.location);
 	case ETHTOOL_GRXCLSRLALL:
+		if (!adap->ethtool_filters)
+			return -EOPNOTSUPP;
 		info->data = adap->ethtool_filters->nentries;
-		while (count < info->rule_cnt) {
+		for (index = 0; index < adap->ethtool_filters->nentries &&
+		     count < info->rule_cnt; index++) {
 			ret = cxgb4_ntuple_get_filter(dev, info, index);
 			if (!ret)
 				rules[count++] = index;
-			index++;
 		}
+		info->rule_cnt = count;
 		return 0;
 	}
