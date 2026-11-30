Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796066471;
	b=eOdeEBGkLTSvVRWupqknf74YQBIS/yl9AK2HSl0sG3Zz6VdaXaPL7OK9xieRH3rV1YAH
	 0AYRl7d0h9MDS3S2MJ5Eh8fGFUv2FLqIuOXWj4O+++Eq7K3/SkHta3lm61E8wJzoD11rK
	 C3tY4alVmZ3rt/vxOo+h3TyIujx3p2JFyzwpraYS+F4EjgKZsdcd7kPOUHAf4m9RJYhRt
	 +G8QpNpkMfiKYASG7F22loUWnaH/XqBGw9i/DP4hBkYCWjF8bbzqKGnVrxaYKallJ9I3H
	 FsGGcliCCU3OYarSsMgK4O1SNzOyugdsbAcfLs/U6h4q8gOHr0BCHHU8WfEf8B9jbSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gXWbNSR6pgYsW6otfY1PGejc54gR5my6unkIFue2y+4=;
	b=C9N4cEV6r47JpKFw1ATAKV3pmrQh1F7APts9pnvSSdiX+UvbqqC1Sbv4IUUR7eQvaE0W
	 scvXcLmqWfEJIS/5MLIjmCbjC0SwWJyNI7sFmwqV6iLP3khHaV3e5d+zZu9v7K8Tvf1Sp
	 UvZlwYj0KAec1l2YQFKBpL6U2NzWv/vRe4Ln/rgh/ab9/ncaPIZQPvEcioXuhVCxMnC7j
	 gU6yMGu4H0IH0BgoXZQn6N4h8o9gyRiVVupJqNnssRtclopLetXbhzqJRPiCgCbchKk7J
	 3vpERw7pfyszsdRbVgYYU1gN3+p96dDtRsWadlI7MXQOvsh3dwIutWbqTc6LNj5NIsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IFogo674;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F9D606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 19:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99F9D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IFogo674
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0481b35c9so62966445ad.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:21:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796066470; x=1796671270; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gXWbNSR6pgYsW6otfY1PGejc54gR5my6unkIFue2y+4=;
        b=IFogo674gV7C1DO1JeUgoaAM7+zZjwhd7fJFlkjijxCIp8pvUNwCoEKsrOWdkpz85g
         gWTJkM11vCYwVtF0oUCRUOx2x9gnz7LUdnvzZl4s/djbTqS0sgY2tLlau9mYQkH0sxfG
         0SYSKaHH50ZqqfD67z9iQwBQTpBdOgT/mhNHtw3xTN/C+WGGTen3g1rvNKLGhhdrXgNe
         vuB8F5DRwujDYinrlA7G9oHA2DA/t2139md4xuhQ6YsZkfe3k56DsRkc8Fc+qpju9ghA
         U/X13KPP+F2byL1T00REr0ZyiMcZ0AhaEcAPttrUAG4wDNmQYKpe9Xq4WoEqAZc5QJ0P
         QShw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796066470; x=1796671270;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gXWbNSR6pgYsW6otfY1PGejc54gR5my6unkIFue2y+4=;
        b=dziy4iq/LGrh3RufNZlm2JLU2c0fucU+zXTEsjyarlyJKPw0gUKRH+0eOVoayiIiRw
         MOLwpl9Zo8Gm8IysDFmlOULMdYKKB7ugBCaAb1XidFSHeO+90eJpKjqA8HL3egvY+T++
         5bsd29BrWh6cGoePuoy3VKvAB6Xmw6z7YhZEsr4iO4JlCU2oJrY2fpAYcx+Y26vdk9Qq
         MNlJRAJGqkFqiuVxubkssMyV7m//jZBp8W1Es/hO2Lr/BVdsPn1bq6Oaf5qM+G698xx2
         t2kNNfP3cqmcneZJj+Ur1rwUTIS8Fofj06edqE6nm378UToIXFUNF04tZ/d5168VntAj
         333w==
X-Gm-Message-State: APuU4Z8Ch2p1HMmQUgULjaR0RnLV8Lsie6Qty9bfitwo2CDuCJe1CftE
	4A/xKNiVIFthp36lom9l+32ERhaEig3817yLiKKTIwn7IMuS1huvnydnsKlO2DLcJDLhgivd8/r
	iRu6v5hA=
X-Gm-Gg: AZFdTZctaXOUUYA+IPOoR90iyux9kGY3ZTwUsx6p08+pDI+e1fJZukKSnqTX7g+qjej
	yT7MkNDa2if2YZD8xpfn+pRpiMETUH9t9yZ1NGQsoI1M+/Pam/uTI75hlJQ2h+xISZy6ek3ju3e
	HuHZ4R4DovR4BGXozNcwiTG5Rv+l13cpyaXeUGP6Mk18yT1UuLuIvSbjqraKTZsJ5cT7/JYY8dl
	ZwM4rRVCbhWmQjXJmPq7aTVXF7Qc6tgooi9UvGCr9mK8rzuysbi26ja4Y9kIDRhDcduWYSX8KNz
	whLz96+tI9TVcHduL1kW1pondVBlcDQ8tVPcpmyCwcfJLmMcRDmonk4X0BA015am84gywi1TUiZ
	51sEy4ASWfya00U3Pv+/7WsVxJV92/E4DwHJIFsPMjxjyGreWEZXwQ3bDX4xdIxL5MWcfxVLlA+
	v8eu4O4cCPbiSwnmUhRutJrVJMX+7KFKQNGJSEHQmzinwz9bMRLgksMS8EZuZDSiZqTjEiAzRZb
	2tf54cTM9/3hG9W5HzC0HCcC3WtIPvnHvoUUCAYjnRxsEJCoIl6BlJO5ZD6Je/mF43dDT6/L6A8
	VngZ4L2ihfLg/CcmXVcJgdNwTvVcTngjcPocc0blzKax22LBHCzqYX/wwbQMhMYc2rA+
X-Received: by 2002:a17:902:e811:b0:2f0:22b2:bfe2 with SMTP id d9443c01a7336-2f03f201151mr311829885ad.31.1796066469959;
        Mon, 30 Nov 2026 11:21:09 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc80d4sm18911933a12.6.2026.11.30.11.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:21:09 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Frank Dressler <frank@dressler.pro>,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next v2] ss: show the process column for -T, -Z, and -z
Date: Mon, 30 Nov 2026 11:20:49 -0800
Message-ID: <20261130192107.609216-1-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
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

From: Frank Dressler <frank@dressler.pro>

The process column was disabled unless -p was passed. However,
ss with -T, -Z, and -z still collects the information, and the
man page requires them to show it without -p.

Fixes: 84c45b8acb30 ("Reapply "ss: prevent "Process" column from being printed unless requested"")

Signed-off-by: Frank Dressler <frank@dressler.pro>
Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
rebased for iproute2-next move of ss

 ss/ss.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ss/ss.c b/ss/ss.c
index f66c0685..0a141768 100644
--- a/ss/ss.c
+++ b/ss/ss.c
@@ -539,7 +539,7 @@ int main(int argc, char *argv[])
 	if (ssfilter_parse(&current_filter.f, argc, argv, filter_fp))
 		usage();
 
-	if (!show_processes)
+	if (!show_processes && !show_threads && !show_proc_ctx && !show_sock_ctx)
 		field_disable(COL_PROC);
 
 	if (!show_queues) {
-- 
2.53.0

