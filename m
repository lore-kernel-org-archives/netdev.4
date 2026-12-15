Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365168;
	b=YcXhR36zyD+3Sw3Me+Zb6W05QRJzunJDwD2QacVFGH9mFVsT1kracMY0HJAiPdXsECks
	 3/vD9Z5O7X0U2qxwGK17+zR4PTmLhvrpcmR/zeDlmhkx4gwJEjQxx9saijBip4Fv4q3tx
	 bTmb3Mf0QoxpFBmwdffJu7kJBJ3B1YN5oMMLhe+Mj7DHs0DF1ySeducmX1TEuIKUebQQt
	 ktkw0akHQ7EYrCZobsHdKlRdb6IzlhAg6ItdTi91a1taSHWWkkZc1uLe7q+OaZhgLP2/4
	 eE0b0NfiM3NUVoN59Sbd0/8LWvUoKYrjWcNFOzQg/jVwP0hXrGF3nh1paLRV0fpOYfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6vm9SC7nGbGzZ6jWYMHQqZXcw8jy70RGdBY8IJQ4aUI=;
	b=beqIfVj9DM1dEKESPy4iWajs/OszxGQTNITrbEz4NZfPWyVIKoeMzK+RqFX6DlicNAzf
	 iV2i+3uswfPif67ona4AG2bRTmQ2z/drC0nTl2pf+iGgeqPiwwelCDbIVTRaJtbnC0lqT
	 /GnoPpj9/4rTnQWNeWl0VzkYirlTvxdqz/XXM9GwcqctZKdRHR07zkCXVuJmWz3pMJI+X
	 ac91whRkNoWnOCQNw0FVZDrgJufUP7gRzT66G8v4SxgL019iNwuEYiB4py4knM7qx2jMP
	 G3IsjLpnscXlpFPIaEUVmKnkb6jAniDiaNVQg6N+0MLuFmOUhd77Y76eDP3Ce/vkX8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hfhukwB4;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C43E606A334
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 20:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C43E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hfhukwB4
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38692f62b22so2204031eec.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 12:06:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365167; x=1797969967; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6vm9SC7nGbGzZ6jWYMHQqZXcw8jy70RGdBY8IJQ4aUI=;
        b=hfhukwB4W0mDqouleLlez1kaBpDdvuzpCj1NPrCoyLQ/1OnJqJAwJSzNce+AI/7U/A
         So3KwHork3bR/5C4XW5i1A1sGrhKXvzD+087Re5+glzhPqTwHxuldDdKdEW9WyKi0KOM
         jFFm/ULRnvwgPjjuYtwTNX89AVbqKZIWDEPOV6VDBR57NaTypzrO5CyvPGFYj5tCgv3q
         58gHgFdA5yZnW0KgndTfFhHE7hfqrES8PoA3JsrHlZJXpA9WcU09B1b7bCbJnVc0JdWk
         aLC0AJ0h3azJwSMTrtHPuecTwSQ4ViwCnrDpH3+dkWGUzIeYAKyAom2vZsMZf4Mn0wdr
         pboA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365167; x=1797969967;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6vm9SC7nGbGzZ6jWYMHQqZXcw8jy70RGdBY8IJQ4aUI=;
        b=QU4qeev60ObN4qlPCSlsQlN3kXPnMIFZkcpf/D0goKCj3LW8j61PHIEmiM9xah78PR
         OoVP+wVnocTOHzb/ZCc+2VXc2Q9u1CoJw7Df6aIBqWZbun1sZX6Pc0CRB7yBBzsZiOmc
         vWcYkCPwvS6rgidB3Aif8uK831rUV30kF4k/Wv+wA1Hed0NQymw7rBGqUg7KGgwheR5F
         NKWWQpd8cby2PK/WSNGRC+aQaG7uZ4WR3fo7HxdNgpfmq8aqiiNUYTsx79uBR/ztckhl
         B6Ee6WrzixKDt4b9BXEzzOCCEnqkpL2K4N9NcyGVxB1OE+IKcOrJmWyR/xEnnTpNXyFH
         Q1gA==
X-Gm-Message-State: AB4q+uG5EalYqRqc1sZ3wbwEappFP3NWL+SAsTu9BV9yh9qw6fT6Kgin
	jy/2o4DrhMt1pdKF7s0Qu12sozxmd1EvwvlydX9TOHK6Y4nVsiqaM4w8cpri8w==
X-Gm-Gg: AZFdTZdyr4I3ANckiW7Hbf+dYgksh3gLYQYQaX/sUXvBTTHi9a8P910hkfM4Gtz0ZQG
	NPhLhFLOoOYpVVrR2AONj8izIjFJ18AWda8SYIHYbSftAKuJcVW2Xvts/3oU8IT8FIX+K+A2mYh
	0RqFEziP+1Q8NMcXP1u91qa+Scent1qzhU/ANzNGMn/V66qxXtcUYzbT0mjCqNMPOOSP0PFKrbQ
	RoOa/7W1Yv91xrW1EOshUSXf3+OfKEftit+/4rVKpBMtpDB51f55VaXGYIO5cUU+dRlpXRMP0Zg
	IO5tSBEFJbz52XZStmUCZ7cZsP58jD2dEga+/t4E39onlITR4hbIWb75sjMgO2gCc4BfAGSD7/r
	RxqYtes2wt7grichzXP2uRpIEc2anYotaoXjTQ1F8qR9mB2tz98cS1x5qQk2KR/Xih6ry9zctHH
	4uEAb8jkjKfF/gGZ9iZRYJH0acTanEZTOlr5CLW8AlfpIH/9uStexhC/7dCc7RPO3C3faV0FkSo
	XxM/vA+MgyyJ5xd+PpbeHbOLHrZjJ4FCp2RA17ECGi1f2Bcs9TWyxMrztTaSSlxVVGduMH98V2q
	aEEISpGlfG6hMr2/omI/2u8aDxiQisEfnDVobpDP3XK0yYjr7hc+RNPwXZ6ScGOL1qaUTi8XviG
	FgyPaC6sh8/UVaQUExsaz5R3Gq6DjlBtv8gTCsnHe9aFCEA==
X-Received: by 2002:a05:7301:ea9:b0:380:d1bd:ed2c with SMTP id 5a478bee46e88-38a546eef7amr604165eec.27.1797365167177;
        Tue, 15 Dec 2026 12:06:07 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:2222:bbe6:49b5:495e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm1643921eec.19.2026.12.15.12.06.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:06:06 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH iproute2 9/9] tc: refuse a handle that is not a number for basic, cgroup and matchall
Date: Tue, 15 Dec 2026 12:05:58 -0800
Message-ID: <20261215200559.1930298-10-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215200559.1930298-1-dave.seddon.ca@gmail.com>
References: <20261215200559.1930298-1-dave.seddon.ca@gmail.com>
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

These three classifiers accept any text as the handle and use what
strtol() makes of it:

  # ip link add d0 type dummy
  # tc qdisc add dev d0 clsact
  # tc filter add dev d0 ingress pref 5 handle 1junk matchall action drop
  # tc filter show dev d0 ingress pref 5

The filter is added with handle 0x1. "handle foo" is sent as 0 and
"handle 4294967297" as 1.

They test the result only against LONG_MIN and LONG_MAX. Parse the
handle with get_u32(), as bpf, flow, flower, fw and route do.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
Before, "1junk", "foo", "0x", "1.5", an empty handle, 4294967296 and
4294967297 were all accepted. Now each prints the message these
classifiers already have, 'Illegal handle "...", must be numeric.', and
tc exits 1. A handle from 0 to 4294967295, in decimal, hex or octal,
and no handle work as before.

"handle -1" was read as 0xffffffff. It is now refused on 64-bit, as bpf,
flow, flower, fw and route refuse it.

 tc/f_basic.c    | 5 +----
 tc/f_cgroup.c   | 6 +-----
 tc/f_matchall.c | 5 +----
 3 files changed, 3 insertions(+), 13 deletions(-)

diff --git a/tc/f_basic.c b/tc/f_basic.c
index eac9d19a..87109c0f 100644
--- a/tc/f_basic.c
+++ b/tc/f_basic.c
@@ -37,17 +37,14 @@ static int basic_parse_opt(const struct filter_util *qu, char *handle,
 {
 	struct tcmsg *t = NLMSG_DATA(n);
 	struct rtattr *tail;
-	long h = 0;
 
 	if (handle) {
-		h = strtol(handle, NULL, 0);
-		if (h == LONG_MIN || h == LONG_MAX) {
+		if (get_u32(&t->tcm_handle, handle, 0)) {
 			fprintf(stderr, "Illegal handle \"%s\", must be numeric.\n",
 			    handle);
 			return -1;
 		}
 	}
-	t->tcm_handle = h;
 
 	if (argc == 0)
 		return 0;
diff --git a/tc/f_cgroup.c b/tc/f_cgroup.c
index 9b94b62e..4e99bf1d 100644
--- a/tc/f_cgroup.c
+++ b/tc/f_cgroup.c
@@ -22,19 +22,15 @@ static int cgroup_parse_opt(const struct filter_util *qu, char *handle,
 {
 	struct tcmsg *t = NLMSG_DATA(n);
 	struct rtattr *tail;
-	long h = 0;
 
 	if (handle) {
-		h = strtol(handle, NULL, 0);
-		if (h == LONG_MIN || h == LONG_MAX) {
+		if (get_u32(&t->tcm_handle, handle, 0)) {
 			fprintf(stderr, "Illegal handle \"%s\", must be numeric.\n",
 			    handle);
 			return -1;
 		}
 	}
 
-	t->tcm_handle = h;
-
 	tail = (struct rtattr *)(((void *)n)+NLMSG_ALIGN(n->nlmsg_len));
 	addattr_l(n, MAX_MSG, TCA_OPTIONS, NULL, 0);
 
diff --git a/tc/f_matchall.c b/tc/f_matchall.c
index e595ac38..504d1f51 100644
--- a/tc/f_matchall.c
+++ b/tc/f_matchall.c
@@ -37,17 +37,14 @@ static int matchall_parse_opt(const struct filter_util *qu, char *handle,
 	struct tcmsg *t = NLMSG_DATA(n);
 	struct rtattr *tail;
 	__u32 flags = 0;
-	long h = 0;
 
 	if (handle) {
-		h = strtol(handle, NULL, 0);
-		if (h == LONG_MIN || h == LONG_MAX) {
+		if (get_u32(&t->tcm_handle, handle, 0)) {
 			fprintf(stderr, "Illegal handle \"%s\", must be numeric.\n",
 			    handle);
 			return -1;
 		}
 	}
-	t->tcm_handle = h;
 
 	if (argc == 0)
 		return 0;
-- 
2.56.0

