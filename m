Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401527;
	b=AvJeMWOz/TdLjDfCchI078ZAtrcPq9V6S8dkqh4cV+Swp26mK+KtpuekckUJSde91hnp
	 2OEn06IUdnnVk/RfXTuYc4QR/U50hNkVdpMfYx6lYpcjVe7snpNNDHSlYA36VSsyTvRzi
	 zV5rreW8o0VDWvHjkiunhsPOWRn90t0/9aDhCrfslJmDG6erwBMhvcczASePqXT2x6PvP
	 tP6w0pWWbS0fkXQnfLgBTiwXjQWPw+xtZAg9pCwLubZWIJTzt+V5Z8r3dPc3eoiWOzXcQ
	 evge75nzYcyjVunssvbUhwzR9pEyh0PI7IETklhFWzGiy4oTfyOnSxnZFqsyWuKa0ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VxeZOegnt5SiYuDHYgnxlZZRPZ2kjW2X0lxrIjA33xY=;
	b=TJTwPt6JKN03HEfIaspxX1YL+l6ZA4tYX/k4A03mO1XaAJzjraa/wi6EAZgQXBlOffIL
	 7OsTULJU3PWjH2nKaX14BuPocVLlQrq15Z3rFIR7eQCf5n3qeCEj9hgCuBAi/gD4mMkbN
	 bQPb7hxSCEqu3AeBoVogjpo13Of/kkzofkrcYwnwO/Vg22Vl39tRhMD0JlYO/yfniRv/Z
	 FqVE49qU69FBs9CbG9eQkqsIc/Bq+RZiaWxgQz4vtQZMJhScl2rQJk8xhdXA9BSdYBmII
	 sfQmiGKD9CQYRsqL2f6BVSedsfJPSjbsBBOtDr5g863PO5x+jbWM5GWW9mDm6e9n6Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PhvhZEMq;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B9FF606A337
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:12:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B9FF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PhvhZEMq
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so775211a91.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:12:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797401527; x=1798006327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VxeZOegnt5SiYuDHYgnxlZZRPZ2kjW2X0lxrIjA33xY=;
        b=PhvhZEMq2Myfp9ff/jM6MQFGia4ZvrYbbcJ5pHghdrNwyTVZK0z+j/mdfPzGff3wUV
         EqLFI1yppaDPYmBTNJRTHzcFaKLtOCpHKXQry0psBmwPAvOGXs+2V9f7fIZVQDT7XNSc
         kudORmsAiMURK04NzN53s+drdC2dAAZQS8IupVADudc7BBNxbAxj6losuCot/gQmNlKD
         ZbxG7q0ggqPv93DQiZYNzOAa9+GYldZ49pfYu8/dSxB64oi7fPvw/pkTgWtOlrdIrxrs
         T8GBKmUWjvbst4VomgbjgGjTqDkGskYmQQhdOEjMS6g+0AD3/5mXv6N6jEaB4vXMrZVy
         uUyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401527; x=1798006327;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VxeZOegnt5SiYuDHYgnxlZZRPZ2kjW2X0lxrIjA33xY=;
        b=dBly+QPZ9LAazr45miNiRBo0pWRjQeDz2S+8Z3lROyyXtxlG86zxVX8tAyBtRem+ti
         6vQTtvFvRyDyfEe9DMU1OmU+GzfCv+GEGFNY9BaVLkY+t4ClkvsfY5UjHAPVuAgSEogI
         XENKB+18qtEpctxDwSq3IeSqMJbr0ht9QSDxMdNf/CEyXT9d05oxduSzWgnpuLp5G/cC
         tZA1/OmFu0Zoe3Ftg6GfoYDyHuAGngttrImCQYtLb/sis1LQjv5P2IRy8oIXbMsyKOqv
         js9NizNjFXJUPaU/pkzoRAHb1y+OF6KJ5fBNmCMpxsww9f8mdWiSwfEnJiLTOQuG4JIV
         tlWQ==
X-Gm-Message-State: AB4q+uGGKjyNHgXmG2tto19StiLgPd62ZcH+KFILw5ImDYmSxAuE2g7r
	8x36Dz7chy0CbYlCyl7NV928qt9ngB/sAmd/LMtP24M71vHWSxlAqwjsLX2NWcHCCP1JzkMOj4Q
	hPnRZyXw=
X-Gm-Gg: AZFdTZewZHF+6JVhMCPr3yhizIDEyAQoFcc0Q6zEDp6MwCAJBuYYHV95CdMY5s2ggMe
	RTd75fMV1nRIlzfPOhh5SLdkRoqlATfkRr4GiKhVPlMRpQgC/X6TScz87K0tHntvbstXi3kvTYT
	DlaREKJgfEeQJPwPuRR4ITmt2YrmRG3gXocX0qs8E9mojMEzeJfaI1gmQN2ZYDj+owm2xKeWk/T
	Tl/l69Sp0z7FbTBYQAsrTa+DDlPqloFAeMU5Re2q5Qsxot9qw44Vo3Qcj7Cqp9DR0dhizw7fDZb
	D54z9seiezqsYmKjUCYZb6NW+eZ/f3FYf/FNeU9rNKXixQDtBwqyYu3E0r34W2FcOKJEBc+DiV3
	fcczvUZwwWkJ+pIAPtQTOhInWJLVCrvMTXNpJpc8GQriE6ewRMhz3RxonvMu1dlrdbbWNqNqn/E
	dpMcYWJHKKfRu4uAfYzs1p+6x2UmxuNZP3mX7uUGwVckGOsPeLHAFOWsagWJB9wRRJGL0M3HM5w
	0p6J/6qLYXNmr8umIE+v/bkRIl7guWJ00ZJ47z6o76pg6Cvl8omZVaun/Tt50leTeu6Q/v862pl
	xG7kWZDUpiraAtfp6pa9Aoh+iEis+tBlWiUK+UTNrMNmdVJO6zke2HBMYZGZ1lrd6pcoyXk8uGm
	fOGh1apxmIwn9nQ==
X-Received: by 2002:a17:90b:1b10:b0:3b8:ba9b:d4ce with SMTP id 98e67ed59e1d1-3b946066c80mr1218124a91.58.1797401526640;
        Tue, 15 Dec 2026 22:12:06 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f81a4sm3950754b3a.25.2026.12.15.22.12.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:12:06 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 02/17] utils: add get_vlan_id helper
Date: Tue, 15 Dec 2026 22:04:15 -0800
Message-ID: <20261216061203.430016-3-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216061203.430016-1-stephen@networkplumber.org>
References: <20261216061203.430016-1-stephen@networkplumber.org>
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

Several commands parse a VLAN ID and then repeat the same range check
against 4096.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 include/utils.h |  1 +
 lib/utils.c     | 14 ++++++++++++++
 2 files changed, 15 insertions(+)

diff --git a/include/utils.h b/include/utils.h
index 87b115d9..979fe4a1 100644
--- a/include/utils.h
+++ b/include/utils.h
@@ -150,6 +150,7 @@ int get_u64(__u64 *val, const char *arg, int base);
 int get_u32(__u32 *val, const char *arg, int base);
 int get_s32(__s32 *val, const char *arg, int base);
 int get_u16(__u16 *val, const char *arg, int base);
+int get_vlan_id(__u16 *val, const char *arg);
 int get_u8(__u8 *val, const char *arg, int base);
 int get_be64(__be64 *val, const char *arg, int base);
 int get_be32(__be32 *val, const char *arg, int base);
diff --git a/lib/utils.c b/lib/utils.c
index 62e4887e..bbde7670 100644
--- a/lib/utils.c
+++ b/lib/utils.c
@@ -380,6 +380,20 @@ int get_u16(__u16 *val, const char *arg, int base)
 	return 0;
 }
 
+/* Parse a 12 bit VLAN ID. Whether the reserved values 0 and 4095 are
+ * meaningful depends on the command, so callers must check for those.
+ */
+int get_vlan_id(__u16 *val, const char *arg)
+{
+	__u16 id;
+
+	if (get_u16(&id, arg, 0) || id >= 4096)
+		return -1;
+
+	*val = id;
+	return 0;
+}
+
 int get_u8(__u8 *val, const char *arg, int base)
 {
 	unsigned long res;
-- 
2.53.0

