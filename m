Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401531;
	b=lcuLrOY+Ij1oYfjctxmv0cppUMek/p/y4M5s0RTIfHpU6SI8BSJ0uh21fMQIKm5Xm95c
	 dZFF6/8RshhkoRkw3iPe1zIem1pu/kSWQOEiFzCivBo5uSmXjBYqPrKqJqHKQyha3sfmX
	 xbJvQEnJAquryiiwoYgB4VGzSlu0YKz33u2BXtG9j8ZAK0YoIYDDtIX+Cc0HdhyilqjMJ
	 Ms0zEchqmK0L01nQEEJz/RU9aSen9fdqc5j0W0bOof6dZWGxQ97FLajyWMEV2vl6J2ezu
	 0rw2I5awDuiL3L24RmHcH27snmQhUfLVBJHMmSrOqM5igY5y4TyLF6XL/Y+cddLByIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QBvxaQhHQFuB9zKzkI/xUBOjdUmileMQZTQQICEl70s=;
	b=BNT/XnO+fLku457DrR23J8IqI/QFWammaAIIgl6TKxcLwhvis/LQ9ZZHwhVL9xAebfzp
	 yizc6vyBMCqQ4TYi7VgEqej0eBSx7RVRHYZEcS0v05wrU1mEymSs63AD+7FBaRCy7yHlT
	 zs+f0W3WXst/yN7W7yBMK9zO3tUuH3viC2enfnXe8DplYVfXFXugS69UvRKjr73XwDxUF
	 NiucBIaUKMgirDtVeaH5XZoV7Kx4DPzUR8XqiWRshPrD7+hnQWXL+rnyzBV9Dvf+S+1oG
	 y+hvO0RsT6EZCcgfGjtODrw5iRdNpU4p+i/WBuI0fOeFnS3nbdpHdxZyI1apEr2iZ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fmu9eNlz;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA5CA606A331
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA5CA606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fmu9eNlz
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8d1aec63541so708208b3a.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:12:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797401530; x=1798006330; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QBvxaQhHQFuB9zKzkI/xUBOjdUmileMQZTQQICEl70s=;
        b=fmu9eNlzPPoz6dgjj3mHhChwtoJfxWHkAqiwJbYt0WptnKNI8htaQd2Wly7SGMiA9t
         /4UfW1xDgecoT8NrLQAng1vdYWnNj55VzYLpr/0uE3lxKgXfyv1PLUAqCMSHhg84ZqdC
         TGY9hKMo2Mapj92+VYltBMjI2h7mxGN2l15+tC7A8Uhe2YsVtYx9n4in/DjlMcC+V2LQ
         mOvM32hy/MGDYo1RdetADWW5MQfpbNsIyGeLXNy2uKuwHjFe7jooi3Jhop7j5rlE9dip
         ng02qdtU7nkKoqFBTrmgx573lmNCIz5yuhjqcV/Dtkf4PntCdrorHyyPBlFJmD99Lkao
         a2qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401530; x=1798006330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QBvxaQhHQFuB9zKzkI/xUBOjdUmileMQZTQQICEl70s=;
        b=DneOMlk27IAYp8oioKJUGbMz1ZVD9zorUGdjDltN41DOMhI28EjwOrzvpp6AfrI5W3
         vaI5OcELAXLkD+gbPH6k/bhmLIBUHlXGsYGhjgFBDcI7bhbHklkpR/hjyJSC6+6naLFj
         alHY981XnkR059uchy/+KyX6EGybVxvIR0lnU7TmJ/AOPFbh3OXZvCsbJ9svayynJpZf
         8VkEMP5Z+CDDMhnSePYNCXaKbaZ/oZaPqNANojv8b2KpG0kyJO9933Il27ldLcpFc5ZO
         MybeEMrvuaAGDkrao0eeZdmZDdqadNDECW307BHjHu3arMG8DYghTjTbhvEX3dmDBPZU
         +Jqg==
X-Gm-Message-State: AB4q+uEfJnFHx/xYVgNJ45plebIXrd5P6MK8GUAQQYouY52fvmpXXNJF
	SuamFUWsnd/d/156zbHmSKaKQcKqhHKYkGkp8ETrVg3mazczf7+cKxk3+vKMEJtsUuLG4Patjx9
	6cpinIEU=
X-Gm-Gg: AZFdTZcIRMrg2lWJYAko7SWs+L14uBYCAs0ufdT6F2qpNcxFcPji6O17Hj8JWJa2g8a
	diWyAc9WkzvmyaFjOiDYYGAQ+hNbSUwbHjBgF5bX6JJVZJKpzSx1RgdNA7K0WPjnZCOPwzAGVNj
	EFGcS2uVhutW2LYRrUjDQZ1glzQc7AP8+lnACZLQO5PSpwUavHOvWSfUJheo7qv+TgwNcgk95pf
	/jtddZSAbyykIyMKvu9ZffLxYguBSHfjm22/reX0witEsaLb0YuLvCSf1eOaw1BjFKS5NQW1yUc
	qE5dPLji9T4F4YO5zhxZlv19yJGPKifrdXueEjPSErxMzLxWxlaepXLNn+vyfFh/NQZT9kTcQYX
	Cpzwlh+FCAPEq9Cwi3Fbq8OegN+G2UrpVktg4ictx+IeFhVIeWFVWCDU77u2a8QP33+CLfIXbZF
	tHXXue6G9fAe59yySwTxkALXmnqCDjnLS3gahiZ14VaopdVKfOz+pDztt37wAgQfpUXlu2SQWmo
	KtVWKIVVUmr8hJuEYyuz5dlvTw+s4kpqiP6murIGWOYUa1oKa6CJVDUe4S2C5uGRMKCFr0zkXM0
	pYYj/C+Uy2u1kvbHerqb21qX/gXPW79TVpMsP+UCPrtl0j1tc5zRxqsgvRQ5eXBosmnQ6Do6d8t
	qdA+cgt/rOyleOQ==
X-Received: by 2002:a05:6a00:400e:b0:8e2:a5ee:b3b5 with SMTP id d2e1a72fcca58-8f0a2b665ebmr1087253b3a.15.1797401530137;
        Tue, 15 Dec 2026 22:12:10 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f81a4sm3950754b3a.25.2026.12.15.22.12.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:12:09 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 07/17] bridge: vni: validate VNI arguments
Date: Tue, 15 Dec 2026 22:04:20 -0800
Message-ID: <20261216061203.430016-8-stephen@networkplumber.org>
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

atoi() took "vni 100x" as VNI 100 and let values past the documented
0-16777215 range through to be truncated by the 24 bit attribute.

Use get_u32() and refuse out of range VNIs and non-increasing ranges.
parse_vni_filter() can now fail, so check it.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 bridge/vni.c | 36 +++++++++++++++++++++++++++---------
 1 file changed, 27 insertions(+), 9 deletions(-)

diff --git a/bridge/vni.c b/bridge/vni.c
index aeb62224..c4b9d586 100644
--- a/bridge/vni.c
+++ b/bridge/vni.c
@@ -40,6 +40,18 @@ static void usage(void)
 	exit(-1);
 }
 
+/* VNIs are 24 bits wide */
+static int get_vni(__u32 *val, const char *arg)
+{
+	__u32 vni;
+
+	if (get_u32(&vni, arg, 0) || vni >> 24)
+		return -1;
+
+	*val = vni;
+	return 0;
+}
+
 static int parse_vni_filter(const char *argv, struct nlmsghdr *n, int reqsize,
 			    inet_prefix *group)
 {
@@ -55,15 +67,20 @@ static int parse_vni_filter(const char *argv, struct nlmsghdr *n, int reqsize,
 
 	while (vni != NULL) {
 		__u32 vni_start = 0, vni_end = 0;
+		char *orig = strdupa(vni);	/* split in place below */
 
 		v = strchr(vni, '-');
-		if (v) {
-			*v = '\0';
-			v++;
-			vni_start = atoi(vni);
-			vni_end = atoi(v);
-		} else {
-			vni_start = atoi(vni);
+		if (v)
+			*v++ = '\0';
+
+		if (get_vni(&vni_start, vni)) {
+			fprintf(stderr, "Invalid VNI \"%s\"\n", orig);
+			return -1;
+		}
+
+		if (v && (get_vni(&vni_end, v) || vni_start >= vni_end)) {
+			fprintf(stderr, "Invalid VNI range \"%s\"\n", orig);
+			return -1;
 		}
 		nlvlist_e = addattr_nest(n, reqsize, VXLAN_VNIFILTER_ENTRY |
 					 NLA_F_NESTED);
@@ -131,8 +148,9 @@ static int vni_modify(int cmd, int argc, char **argv)
 		return -1;
 	}
 
-	parse_vni_filter(vni, &req.n, sizeof(req),
-			 (daddr_present ? &daddr : NULL));
+	if (parse_vni_filter(vni, &req.n, sizeof(req),
+			     (daddr_present ? &daddr : NULL)))
+		return -1;
 
 	req.tmsg.ifindex = ll_name_to_index(d);
 	if (req.tmsg.ifindex == 0) {
-- 
2.53.0

