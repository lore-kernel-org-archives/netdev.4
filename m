Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365163;
	b=UgPjbnex4GUCTRXdVLAWWTBo9MSt5IUBVxnCME14l8/pUdGhMeH74+8sUFBONOl/hvEI
	 eSlxAWZ9rGJy0/6SMWNS4ZvS8icimGIcMBIGYSfE3BxI3ykXyPqQC5wnrqz2kQzKMeMlK
	 pdGLVbCgfiRbFpIUpQVUlXw0yKPIHECr0wpm56HbJ4USaRx5bTTvVteVQylmILi4y/Q5p
	 k2DQvPwJoGAlwz0I/R3vU2Fm4Q5O4s7KKCYZYV7+jZwFaWLFqYcz/xr4mlRJ27pyewlR7
	 9gchd6DS50IaLdZCu1zGYqbBPL3e28s49FdLpNwhV/+z1HleiIaTOTZxk8jmP+XkvPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XgbD7FNBURJBp1tXy8SGlokqZFRwlKXRTxbv1oUgFIQ=;
	b=0NFsEGLdngdfxSP4Gi9UDYylIHQPSQQO8gLt/yo/hiBc85eP3pUyEQ7RqSh2WuzjXOFp
	 wdymDrtVBBUHByTe0C0J4CIuWbvJY5qtTymXZ2skCWJLVyKMK1XLvEF06HJjeVbCFc7v1
	 wkAXK402KOtCIfPY0VxMe4dKTHPMiKhlcdOP5KBpwDqigUfipwngfLCReU0uXJhjq/jBO
	 APCrH/8lmwDIRQnNVr8fLnmVtu6LpkJfIeeiidN6HNYEHc8d8Pwt4+BE+sJ3GtFldLn2B
	 DJ90J+7HDRdZIwBiW8iGAKJsQv8ynom495lNQFVjk02Dt5NpuOaX0iidfWjwynbAejw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZKiGmUk;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D84606A334
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 20:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9D84606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZKiGmUk
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38431138772so1561478eec.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 12:06:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365162; x=1797969962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XgbD7FNBURJBp1tXy8SGlokqZFRwlKXRTxbv1oUgFIQ=;
        b=vZKiGmUk1eyU1JkIMXjbkT9ArdALBxJ7SUQ1op5Za9QfYo3lRbeO2ll4JwvMrbkh9Z
         SHU8Vhumepub+OgF2lhSyrDbwt+Ik5vvBtW9tkX2uKMJ5eS23heOft/+giZ2caA9lNve
         40T2P4MZTQolb0uDvLnC4/CdA21CcUp2J10j7O9/COgw9dRUg3PP6BOT5rufJPbwV8Vl
         I6ZzYK0735TZfpKIYBNF6FYbmoy9tkU4/HK0jH/ibHWbppCaWgGSUh5fVjT7NkxH+YtU
         bmPS/7qF7Hd3ZMX8Y8UAODL/ARR2uTrZRpB4zheMwcPCcRFGq/3iuk7jHV2YaupIIpfq
         ppbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365162; x=1797969962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XgbD7FNBURJBp1tXy8SGlokqZFRwlKXRTxbv1oUgFIQ=;
        b=2xOtA8d2fi7LT2CrcXnUxQUq1sXWUKuk9ot9Zu6hAdqDnwumVyLmJzg6w9kpN3n+cs
         r8mIIjOiwU66n2NrOUVaw0CkUadinKQHTNEpewaC0a4j81dwLzS5X+zbB0v6jVo2ODk5
         ezsrbexVvTmvE1vngbWviv9Yw571aQeMpkpMcRK4hhaL2EbNqQDRD/lx1why44g/KO9P
         N1cCb+KkKKTeBvKj2KKVCMoeHBVOXpyFdJ/J2tyNtJ9fFUrsmx8W0jwZ4OS1y25xiz6q
         C9xT5LsWqtAy/QvsL5t4h52hJu9vEG6EVMwO1fcLCH5L8FFyAy7UZOpQ1iVt09iZAcs/
         ni1g==
X-Gm-Message-State: AB4q+uFMC1NB44R58dasZEXkZXYFidTNnHjR4dHWKNkCAR++Jjqoa6YI
	pARg41yqlb7pC7RPz0IG76NVd7kE0fXWNYAUoZgEUz144Fqj9foOE2XNNODsWw==
X-Gm-Gg: AZFdTZeYjY4MiGuvbs4vW9PXG/BwLB/n0OA6YqP+Gr2nY6+8K0+P6gioO54K0XD8+A9
	kbx3xvlDaqT6ujXOIZrnkFIT8A4u+TN0SIuPkE/g4fjo1WBjOVK9WswPN5VSBdV7B/vb7XoN5Fl
	CD7Wy+0akqBC+9SVmnQXfl1erVnyg46tLkteWq/3keBT9FHHxY+8GUmCYSmNHNesMoWRnE4J5Ec
	selEBOg55DmyXOHcH/h7POXh2Kw/ybP/jDWS/noim7zStLZo5cQXDRtIIgKMu1jafqsiuWHEecK
	uR014F0+YR3iVnherIi+sQ6YqKFOIlRCccTdozmhJmd1jRhxBu9MzdqaT4K6OTeGwnXwcDJkfBd
	a3n5cRUTikbNvSZiFwKUsrAZGwSlO+Q/xyzCuFSCBpwj4JJUrTIZb4JcUwncNj6bxhCtxtoK+wB
	JwOavMc80x42u89FJJfRo43vIsbMzwDp4+EWPPgp1k3zLnVafvr1pnTUKZRK/MPFaPnuCXaGYtw
	JAiayqgTY0/lcnXd8XsILgID+QDX0Hxrx4G3zvSn/96dMjeGOD8FdVMCCbbm70FkynrldHSWuXt
	5OeNFREF+zdRtmvVLpw26m5M4vxXdOn7JH3fRYDR2R2c1Zs8bBFonz2IsD9KFvYXJQ8080u0Gdg
	WTi5XzffkkNEYJkI7ZTbJW9UNa13CAtN7//d6W2eLkAZ/dw==
X-Received: by 2002:a05:7300:3084:b0:387:4f69:3c1a with SMTP id 5a478bee46e88-38a53e31cc4mr649971eec.1.1797365161491;
        Tue, 15 Dec 2026 12:06:01 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:2222:bbe6:49b5:495e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm1643921eec.19.2026.12.15.12.06.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:06:01 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH iproute2 2/9] tc: filter: do not ask for a parent in get on a block
Date: Tue, 15 Dec 2026 12:05:51 -0800
Message-ID: <20261215200559.1930298-3-dave.seddon.ca@gmail.com>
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

A get of a filter or a chain on a shared block is refused:

  # tc qdisc add dev lo ingress_block 20 clsact
  # tc filter add block 20 pref 1 handle 1 matchall action drop
  # tc filter get block 20 pref 1 handle 1 protocol all matchall
  Must specify filter parent
  # tc chain add block 20 chain 5
  # tc chain get block 20 chain 5
  Must specify filter parent

The usage text has no parent for a block, and add, del and show on a
block do not need one. tcm_block_index is the same field as tcm_parent,
so a parent given to pass the check is overwritten by the block index.

Skip the check when a block is given.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
Before, every get on a block exits 255 with "Must specify filter
parent", for a filter or chain that is there or not. Now a filter or
chain that is there is printed, and one that is not there gets the
kernel's error and exit status 2. A get on a device with no parent is
still refused, and "get block N parent X" works as before.

 tc/tc_filter.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tc/tc_filter.c b/tc/tc_filter.c
index a67288e4..31f27b1f 100644
--- a/tc/tc_filter.c
+++ b/tc/tc_filter.c
@@ -524,7 +524,7 @@ static int tc_filter_get(int cmd, unsigned int flags, int argc, char **argv)
 	if (chain_index_set)
 		addattr32(&req.n, sizeof(req), TCA_CHAIN, chain_index);
 
-	if (req.t.tcm_parent == TC_H_UNSPEC) {
+	if (req.t.tcm_parent == TC_H_UNSPEC && !block_index) {
 		fprintf(stderr, "Must specify filter parent\n");
 		return -1;
 	}
-- 
2.56.0

