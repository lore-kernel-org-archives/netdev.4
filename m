Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401531;
	b=qSXrOeaD5zDN/9BU8G051oSF5rl2loLJdjD1cdlhx0qezHPewWINm71z7pbLfT3hhwTS
	 8I4cZlXs31hizeVu2clEYAyShx7TYGlY+TLKgcKrZXWRJPdk0CZeGfAmZ1LBWT/Nqae2Q
	 hm0cMv4xmAqpUB9gUCw+aO04DohInRQbUWbmn0ImPLZWiiIFHWGi3nfhk6e52Tx7NZHur
	 /12BucJNUviSQvL510ZlwPu1ghQruHt6VqQ5ysv8Jx00jKgg/CPSpIc30ankFNNFZ+nlX
	 IWxOhppd1tZ8Yi7sPeqb+ILvVAOZ2vGTRLF7DKqN7aQ6D8vBl5fnPe5+K0YQVQCg0GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fAvJ/qgzTRcNXtOCHGvjWjoGOiFvDsUMbV0+uMP1b58=;
	b=ep9rnAPw2JxqrrFyZDFMlu0qX0Kf8GrWSmal4nUgqr3H+psYtSOca7lKQK4x0sapT+RX
	 68VzzCYum7ab8p69d42widUVMv4UGn5TAXWl8yfJPhuV6ZkiZ/UGZk3+f6Xu2nFi4Gia8
	 ti4qc1Y16DOM+8nwECIsBwTi1Slv8oRswhz1D9EWf6r3a+DxZXCKcMtXwMn+oacpMyXkA
	 uJhTBGW+ErorDgs4nh+K23ucwNQ+JIWRZRiZWgo2i9vnXCmSzujpsRWSVajOJbTPz/mp+
	 GIbvKMpG8pbXu5BOtpUggkgHqi7o3tbLtHXl+rufqDvizB3FnDA6yppB+OVQLI3PLGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=s25a0TOR;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C062606A68A
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:12:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C062606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=s25a0TOR
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so794243b3a.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797401531; x=1798006331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fAvJ/qgzTRcNXtOCHGvjWjoGOiFvDsUMbV0+uMP1b58=;
        b=s25a0TORYpYIEEizmPNqSLZZnbLafq/+4bUnK/diTkXs1A8rFIdrfbvFicF8guusHR
         CKnRBJJRUJPZJvho9wcroaqg7v/LKvq2SVcD9lTvhpIcMu4DWLe31afZUr3vlZ/8DOHU
         AEHuIhc0hOQx86hX2sALJpsf9FjNKdQuqJKa9ftMsEa5ZKH5P2gPqQAccQOQlNoKR0aA
         NYDE1eOVwftxd4nzT7nJY57miIj6+S47kQXJLSj2sRyrYwHlz2WExzOa+b0IPqveugEd
         dMRLW6wLZE/7bRLXFzj9dlcZ7sSzeMumXdZQEABYKefS2IADNcLJI1gngBSDYBPJMSr9
         ljHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401531; x=1798006331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fAvJ/qgzTRcNXtOCHGvjWjoGOiFvDsUMbV0+uMP1b58=;
        b=osWkN6WpZ1GfpzLZrJrrOAhYPowhAq7NVTOUIVOcLByC8o3zGhjDGpW9yIV741vUfp
         1sSiSkszZXJeaBxNvI4MB/8xkL9UBjN1QJszOLpe7w6ulA8J0UtgXdztjsDW46zCmF5d
         NkycV8zxzcM10pqtmaNLIg15BgDhaZmBcGGcfSjIa70GsSNDRiCwQPTcpzmI8lIZ/Go3
         WIgdHKLfKGw+ogrVvck9VGAzdO6+GFwv0UrM5EvxxOz9tEIW4q9FS0D7lUWNQ3yBChRh
         P9FvvqD4iEmvpugey1Hg7xPFK0/N/nY3aFdze+h+KQKukrxjXY0NE/KAhdLOe2sfkCI7
         yS3A==
X-Gm-Message-State: AB4q+uGO8Cg+f/0FBTFyWiAKPxXAOXHVhvmnBVgvtiqnL+7Jhb0BzkkP
	TZT1KV+XaYnG/g1bxvRqaYGDmtNTjNvSHJuKvACHrjXuUg51So+3zbjFlT9gKouJ3CXusCXGd8V
	wXQ1cIuo=
X-Gm-Gg: AZFdTZfqu80oqvb5Y5Q+mtkF5nEYklmL9N4HaQXCRkAMnuDVOg76HkKderfwotDYK0T
	9whzYCkJGkrq0N3DGZKNWMyS385cBwVyNzUB4I7czRT7GjBSrj5v0/5IDguwgVVggPzBQsUNkmR
	JeoaDYypCtxqDhmPs/y/ZYpiWm+3zpt3dhp+Go7a5ocLezK7l4BPcgJ0bTh/joYRQD6O/EUjONk
	iC2QZp42+nusMUSo9scS4fIOJEMD++hYq32kiUoYDxSeZlhAAydisXgiricTc7ZIt4VW7KJ06jy
	R0NMcDbC1Nrp8f2Smwpn0VqR8+n3M5V8ObUKRYIfAGQ+KLp/e5fcHcpWNT7H8/qKm0KfFndXXkz
	9jHMtBHVXPUqUfscQ8kpngSEMW8072iSiFGycGx2F8XWR3wrS/Zmo1b5BmizkfJEz/FptAPuNRk
	gD5uaV9EAB59zvkPj+N5zce9nLvp6+E0ZGoiAtEOuAkONhN44LgHPqgYNkNAFJH4QvHQbhGoRh4
	qurH1wIK8gGO1mEgq/VgrlESQl4icXzC41Mc3fcSoFoqohjYj8ASggC2QVO7X3+R1KXaBeEzUZu
	yEpe94uxwWeJA+fJgEtlhBXNPNg3rCPQb6i027Uwk08R5VfUmpwKi+dVgCZn8aJX3XU/GoX2hwt
	WNno3XG4niZp3Of1rEVTCaEurCpgIE5MdLdQ=
X-Received: by 2002:a05:6a00:a14:b0:8e1:8f12:314d with SMTP id d2e1a72fcca58-8f08c545febmr1073197b3a.20.1797401530830;
        Tue, 15 Dec 2026 22:12:10 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f81a4sm3950754b3a.25.2026.12.15.22.12.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:12:10 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 08/17] tipc: bearer: validate numeric arguments
Date: Tue, 15 Dec 2026 22:04:21 -0800
Message-ID: <20261216061203.430016-9-stephen@networkplumber.org>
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

atoi() took "priority 5x" as priority 5 and wrapped values too large
for the u32 attribute.

Use get_u32().

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 tipc/bearer.c | 27 ++++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/tipc/bearer.c b/tipc/bearer.c
index bb434f5f..0a8261b8 100644
--- a/tipc/bearer.c
+++ b/tipc/bearer.c
@@ -488,6 +488,7 @@ static int cmd_bearer_enable(struct nlmsghdr *nlh, const struct cmd *cmd,
 			     struct cmdl *cmdl, void *data)
 {
 	int err;
+	__u32 val;
 	struct opt *opt;
 	struct nlattr *nest;
 	struct opt opts[] = {
@@ -522,14 +523,25 @@ static int cmd_bearer_enable(struct nlmsghdr *nlh, const struct cmd *cmd,
 	}
 	nest = mnl_attr_nest_start(nlh, TIPC_NLA_BEARER);
 
-	if ((opt = get_opt(opts, "domain")))
-		mnl_attr_put_u32(nlh, TIPC_NLA_BEARER_DOMAIN, atoi(opt->val));
+	if ((opt = get_opt(opts, "domain"))) {
+		if (get_u32(&val, opt->val, 0)) {
+			fprintf(stderr, "error, invalid domain \"%s\"\n",
+				opt->val);
+			return -EINVAL;
+		}
+		mnl_attr_put_u32(nlh, TIPC_NLA_BEARER_DOMAIN, val);
+	}
 
 	if ((opt = get_opt(opts, "priority"))) {
 		struct nlattr *props;
 
+		if (get_u32(&val, opt->val, 0)) {
+			fprintf(stderr, "error, invalid priority \"%s\"\n",
+				opt->val);
+			return -EINVAL;
+		}
 		props = mnl_attr_nest_start(nlh, TIPC_NLA_BEARER_PROP);
-		mnl_attr_put_u32(nlh, TIPC_NLA_PROP_PRIO, atoi(opt->val));
+		mnl_attr_put_u32(nlh, TIPC_NLA_PROP_PRIO, val);
 		mnl_attr_nest_end(nlh, props);
 	}
 
@@ -633,8 +645,9 @@ static void cmd_bearer_set_l2_help(struct cmdl *cmdl, char *media)
 static int cmd_bearer_set_prop(struct nlmsghdr *nlh, const struct cmd *cmd,
 			       struct cmdl *cmdl, void *data)
 {
+	char *arg;
 	int err;
-	int val;
+	__u32 val;
 	int prop;
 	struct nlattr *props;
 	struct nlattr *attrs;
@@ -666,7 +679,11 @@ static int cmd_bearer_set_prop(struct nlmsghdr *nlh, const struct cmd *cmd,
 		fprintf(stderr, "error, missing value\n");
 		return -EINVAL;
 	}
-	val = atoi(shift_cmdl(cmdl));
+	arg = shift_cmdl(cmdl);
+	if (get_u32(&val, arg, 0)) {
+		fprintf(stderr, "error, invalid value \"%s\"\n", arg);
+		return -EINVAL;
+	}
 
 	if (parse_opts(opts, cmdl) < 0)
 		return -EINVAL;
-- 
2.53.0

