Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360954;
	b=3kfTWFZ8hFhNdIqQgPKz3kckRRE/oUg/F/8AGC0s9bLbRYT1ArbZ6aeYCTCEbzcqlC0D
	 mqPMaCsms1YqrpPDcjVmlRJgkHb3ODI0hV2WZC3VmXpiETwmvLVE4Z+s2D0A+OWiz2mPC
	 8AnSXc4EW6dK2HsrghTv9ZPRuT3n1UcpoOi6UAsgvxMGAU1+0cbtk4+Alh1hpJIMIEEL8
	 6OsD6TCyC3EC0rHklzVoEu8lcZ9pWxFEIKMqLC48CwGgTU1fpGZH9e6Ih8m0GpN1fALht
	 xGG3nJFvXKvQ66HQU+GG7Kzn8afvKRn4PNLodRqfVk0rP9QsGAH7q9OQVaAdTnz/KtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pRBx87VFdFNwoLhc1okmbiG81dI83escDGGrnv2kzdA=;
	b=Qrlj/3VD7x/5YH9VuuIvS1ak/qKej3c7vWEq7KDlWl4W7vj1bOJ/iDbimNNgQIlWTz9z
	 6noX68aKRz8rzbqInknGLAHHds5apsWMvZ4rxWVr80063BVpWoiHvNzwS0JL8fKOPfi64
	 HE1DBbAQFs3hI0sweg6i6SEDn88bX5WQBqv8v4MS5xcBVhl+2F8e9HUKcTg+lWzrWDqVD
	 2UMylXAAhF7W3nrgRzq3ZgIOOMp0ZEIh+7iV3IKUpSH8qm4BAgl5gH7dKZLNqHqUZKiJk
	 sHV+BKK7Gy2yshW4S1vxYu2Fj2lCw/HSovewwmE9rEwp6z/UHiKuqPxqRodiia3Qq3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jydGe5gY;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DFE6606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 18:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DFE6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jydGe5gY
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1525052a1so435910a12.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797360953; x=1797965753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pRBx87VFdFNwoLhc1okmbiG81dI83escDGGrnv2kzdA=;
        b=jydGe5gY7ESHZb9nXnF0wkuvAb19fqA8wbPGZAJR73cve8QJ34mxMiuhuqCBEFW0P6
         XrakSHLOF1eIhGvz5DTrMuIVZ8p35mCw/lznaqtkt3HfeaJ0p485rkmNhQp3xJ/xb0mn
         Cmws6jLPPGg54o8bhGRlFRsira1IqZxytKKYvsyvkGIkCxnpRGLSQUSyV9liKtJ/90/W
         0KVGKpnP57oyO3Rj1uk7uje9dD8CJzGa16OAER4xYkQiEMqQouaiTXFD9HqL8XhkoQGN
         +hnCqXLU1waItSzdb82bvI8rISqV4pnXYPGxNPK7al0ndnbm42xMLrmraWcD0im1LDgD
         0+mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360953; x=1797965753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pRBx87VFdFNwoLhc1okmbiG81dI83escDGGrnv2kzdA=;
        b=0jtDK0KuF48vTSdBIz1VDbfox182Wn8gZB3x6OpBMP4DoEIQ+SFa+BlAgaE+H9rJSc
         ewWc6TVnPLPX/pgKx6gJ28H3tUvKBZrJPqVk1XxLRYVVyPQammPbQ7W7kL/1CpklscsO
         elWbDcRZrxtSs1xhMV7penSxL7GG7jev2pNBYy1IGeVcKirC+6mj8d95tbqK6DbfDjea
         o6U431VZe7+3unOoWrCrUA6T63X8MFFUbFF6epcKHEDzqLB5mPt1585jODKk1iEXn03u
         NErO8eDS7XrNp6y2+eKpHxs6QzPIRpdD3NVbnk8S9c6/ALbySp2MYcdLqYKvLvSAtagp
         4Ldw==
X-Gm-Message-State: AB4q+uHR5KFQW4yJwVOGhczkDRMoOJYulNfMPYH7HTUh7C75BlE+WMtY
	z2VIgfsSqbRRlMVoz2yjeBwPWwbCj6RmOnl9tDZEU3PVogISyJBk+mPStqdQ9DJX
X-Gm-Gg: AZFdTZdZuF3R8ZWFXHPLYC7INu2PY1VVS8Ft8BsJLdAg0g550y9XEuIURgTlv8RA57h
	+nzWKFIElBBbpaWZdcvP9j8c7KAdgaj9kKgk7NYSURL4DGve7mabOO+i0d1FOIFuqwJfN3y1BU0
	JobcttTTPrtbD2quEAYzBZqKFb4ze7F94UwcjCtC2kZPX6gTidPDGwmK3xvw0jhwWxjirVkXO2/
	AyuA08SlGAEj42w5y60J8jTZbJDwaKObpmT8L2/P5dT8NaWH7cVLrQSshEFj2TdqlVqICrIolkg
	caVh8PEScNATh2H7dZhgOncHIpVIjF0RmCjHOj3jJhQYr8HHFW8BLpgvm1rhek65hEFww0tYhxN
	p1V+P7TorwgD7Ctm1V5ZnJholBX8562HSDiiBjsMZ7hIlfimfXHeJ2Fdgdv1LDzueVzP4BWz6h2
	YdEDRKgV/P9/3xLcVXTOxm6GYfOAdaYllw8MkjAsn1+P42uhleAlyQlxMWYBm+bVQ83DgBWgDw2
	DhiWRcfW+MuvGH1ps1wM3FTohjXsLdNC6ClXQM3o3a8khvmNaJIENMfic8rgRQr7oQhi0fQFFj9
	oI5Hoz1vfFj/5thWafEUY8ivbegtuB7WSIfTqpaRWTZx65wEKy1AFjNDB8mIJ5s94f607HA6JYZ
	Nu49/9aBaJuGdlkJnkontVo/9JUU=
X-Received: by 2002:a17:90b:3ecd:b0:3b4:ac3:8af2 with SMTP id 98e67ed59e1d1-3b945f06f5emr348645a91.27.1797360952655;
        Tue, 15 Dec 2026 10:55:52 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:d2:60ce:e9d8:8ac8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c3a3sm2874556b3a.5.2026.12.15.10.55.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:55:52 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	jiri@resnulli.us,
	jhs@mojatatu.com,
	shuah@kernel.org,
	donald.hunter@gmail.com,
	ast@fiberby.net,
	toke@redhat.com,
	liuhangbin@kylinos.cn,
	j.koeppeler@tu-berlin.de,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	vishy0777@gmail.com,
	tahiliani@nitk.edu.in,
	"Hemendra M. Naik" <hemendranaik@gmail.com>
Subject: [PATCH net-next v12 4/4] Documentation/netlink/specs: tc: describe fq_pie per-flow class stats
Date: Wed, 16 Dec 2026 00:24:34 +0530
Message-Id: <20261215185434.389210-5-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215185434.389210-1-hemendranaik@gmail.com>
References: <20261215185434.389210-1-hemendranaik@gmail.com>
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

Add the tc-fq-pie-cl-stats header for fq_pie per flow (class) stats in
Documentation/netlink/specs/tc.yaml with its five fields:
- prob
- delay
- deficit
- avg-dq-rate
- dq-rate-estimating

Extend the tc-fq-pie-xstats fixed header with the type discriminator
and the per-flow class_stats fields that follow the nine legacy
__u32 qdisc counters in struct tc_fq_pie_xstats.

Update the tc-pie-xstats delay, avg_dq_rate member comments to show
units as microseconds, bytes/second respectively.

Signed-off-by: Hemendra M. Naik <hemendranaik@gmail.com>
Signed-off-by: Vishal Kamath <vishy0777@gmail.com>
Signed-off-by: Mohit P. Tahiliani <tahiliani@nitk.edu.in>
---
 Documentation/netlink/specs/tc.yaml | 57 +++++++++++++++++++++++------
 1 file changed, 46 insertions(+), 11 deletions(-)

diff --git a/Documentation/netlink/specs/tc.yaml b/Documentation/netlink/specs/tc.yaml
index b6ccc645b0e3..1f25222750dd 100644
--- a/Documentation/netlink/specs/tc.yaml
+++ b/Documentation/netlink/specs/tc.yaml
@@ -894,6 +894,32 @@ definitions:
         name: memory-limit
         type: u32
         doc: Memory limit in bytes
+  -
+    name: tc-fq-pie-cl-stats
+    type: struct
+    members:
+      -
+        name: prob
+        type: u64
+        doc: Current drop probability of the flow, scaled as an unsigned
+              64-bit fixed-point fraction over [0, U64_MAX] (class dumps only)
+      -
+        name: delay
+        type: u32
+        doc: Current queue delay of the flow in microseconds (class dumps only)
+      -
+        name: deficit
+        type: s32
+        doc: Number of remaining byte credits (class dumps only)
+      -
+        name: avg-dq-rate
+        type: u32
+        doc: Current average dq_rate in bytes/second,saturated at
+              U32_MAX (class dumps only)
+      -
+        name: dq-rate-estimating
+        type: u32
+        doc: Is avg-dq-rate being calculated? (class dumps only)
   -
     name: tc-fq-pie-xstats
     type: struct
@@ -901,39 +927,48 @@ definitions:
       -
         name: packets-in
         type: u32
-        doc: Total number of packets enqueued
+        doc: Total number of packets enqueued (qdisc dumps only)
       -
         name: dropped
         type: u32
-        doc: Packets dropped due to fq_pie_action
+        doc: Packets dropped due to fq_pie_action (qdisc dumps only)
       -
         name: overlimit
         type: u32
-        doc: Dropped due to lack of space in queue
+        doc: Dropped due to lack of space in queue (qdisc dumps only)
       -
         name: overmemory
         type: u32
-        doc: Dropped due to lack of memory in queue
+        doc: Dropped due to lack of memory in queue (qdisc dumps only)
       -
         name: ecn-mark
         type: u32
-        doc: Packets marked with ECN
+        doc: Packets marked with ECN (qdisc dumps only)
       -
         name: new-flow-count
         type: u32
-        doc: Count of new flows created by packets
+        doc: Count of new flows created by packets (qdisc dumps only)
       -
         name: new-flows-len
         type: u32
-        doc: Count of flows in new list
+        doc: Count of flows in new list (qdisc dumps only)
       -
         name: old-flows-len
         type: u32
-        doc: Count of flows in old list
+        doc: Count of flows in old list (qdisc dumps only)
       -
         name: memory-usage
         type: u32
-        doc: Total memory across all queues
+        doc: Total memory across all queues (qdisc dumps only)
+      -
+        name: type
+        type: u32
+        doc: TCA_FQ_PIE_XSTATS_QDISC (0) or TCA_FQ_PIE_XSTATS_CLASS (1)
+      -
+        name: class-stats
+        type: binary
+        struct: tc-fq-pie-cl-stats
+        doc: Class statistics of a particular flow (invoked via tc class show)
   -
     name: tc-fq-qd-stats
     type: struct
@@ -1032,11 +1067,11 @@ definitions:
       -
         name: delay
         type: u32
-        doc: Current delay in ms
+        doc: Current delay in microseconds
       -
         name: avg-dq-rate
         type: u32
-        doc: Current average dq rate in bits/pie-time
+        doc: Current average dq rate in bytes/second
       -
         name: dq-rate-estimating
         type: u32
-- 
2.34.1

