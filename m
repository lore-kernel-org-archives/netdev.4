Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401532;
	b=jI+OQCmdfoxoWgmV3Tc9tARInht+ZvlFredwMs8reWMIzqach1IemOvXjTQ73XsrSIJr
	 LxLbvJvdlNi4XFxcLT4ipAYucGyGld5b0ezz5Ocpc+nzLTXSW1U40+kEH1jtnyLSUf5Tq
	 bAf+eLMwCXSF9XXcTygeCJpQooD9sScmfdckjg2sZUpEZ88YPrBZxEELd2RRQlusFoPM7
	 /loPzTDJbn2eRRZitAOjr4hh3yALP/+MVd7pEMAMBZLABVeDhMB8mlyiXBhWYK6dwiTxK
	 2F6fTyC5abrayLIyfMfmY47a3e1zGHudiExdjXkZkAO+mlkKkDa5QxBalcJwD6hPztg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4AcNgmAdkdqXZlYWxsO6GzsN4ZZVKE3+q54YZfs+pGw=;
	b=HWHJusnDYDr8uz7KQSu1P/nhZFbfcMqqKVwmmFbDE//zjG0J2elrwykAhUnrLwOAxMfz
	 PIxMs2AIjobsw2yowD9T7o3CFsbT5M8DIhDrpvZoITh9RMITMqarcq60MKL/bHuihqmYE
	 NdCF4iaB0abCaiUdVRBTq2PeCjYK+Bny06fCKIDaSUQv/5KvEWrhBuwDp8Pi8MP1igFo9
	 0QmiC9pnDldGjxnELsvWy4A64bUzu4mx6gicz0apnz3F4PPZWk7FCsBdBu4Dm0QESyoek
	 vErRaJIK5CTV9WY6g18LUgX5F3sUpfEURs4a8glgb0tl4HSBIPjA+WvFAcxL8uxQgkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZfgvB3fi;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F10606A6AB
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44F10606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZfgvB3fi
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e9316550d7so809091b3a.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797401532; x=1798006332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4AcNgmAdkdqXZlYWxsO6GzsN4ZZVKE3+q54YZfs+pGw=;
        b=ZfgvB3fitu+fr01ieWoymYp5g/bNh2OE4D7dzZ8b7ZQMdKtaH5iUUNZcaA35ZibhOU
         ryPQX3FFhSbSzULY0oTZVzyMWOwj9qjotIMPcI9sRYApt0/r2AcZwMHm0kEWrSz/S1L/
         cxRyAA/l+jhL9MmpfRpIJM8xatrd82nHQ8o0TotIdLl7k5NFrDNd20TWuQU6CsOqO1F9
         pMufpJGCB5BLuU3IKOevOOtngIomVrb/ZyapATmR53uSVs2KKjs0FYtAhdb+d9AHpGZK
         kjaW3gI4St0zLuisoFQr1x71paEg1jOtX566kreRaUNGH/I9izkf5xmG0B96T8l4fgX8
         aFKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401532; x=1798006332;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4AcNgmAdkdqXZlYWxsO6GzsN4ZZVKE3+q54YZfs+pGw=;
        b=Qqq4xUZtTd2PMlFKirR/cygAWPCAxl7xsGizZJFwM/j/bEIB/HQ+Rq45UbLr1fyA2E
         QfyJn65GhYWr+6k64zIoih3rRKviUhNSwP8PTAhv241+ztobEeiivEcgsDSqch+WQkqH
         9oyhT04y6hXrjSi86mT+tIrGx2m/Kg3cSUTG38xQlq12i6PNepHW0gtJhsrvGWHBLQu4
         nhPklXhSYl5jKd440uKVIlQ2/x3qS+mmARAaiPNkrrcSp+0CFyVm9yGMIcvBMzDUTApt
         tX+0BTohB9NFTHUzLZzittpUcK4kWWeHJRHsuKP710LBHthbXcHYUZ44hrSn+lkBzxxC
         jEWA==
X-Gm-Message-State: AB4q+uEi1NaBeSBcGNjse9nBiIDehTveK1H2EKTx00KCzMZ0YFSUfaz3
	Lsc08Ac9UhfcCevsd0gv2YsSm+5nwTEHH89m2VYxapTbYToPLSJ8OUHloOMN3nJD2BEp0nD7Wgu
	XQ5ZG5Mc=
X-Gm-Gg: AZFdTZe/oQ62WPeXDw8xI5UNGCKJJXubQmWG7xpUde72kNza3LyzO9h5+HP1m50/n7V
	UsVPtLipTJv/8iWGLpgUb7yy5cl1bfTHfz6rz58a/0OCAB/qQezGOnxe6J68A1ysPcRg5sAAByT
	ZQhkwycXDrIY/WVtKCFnT72BAWMOa5ag38Z4wsKuuMV94rqnAM8qb+VwcIAjhL+2DVj5eIs8sMh
	WXQF4uN0PuRYuyW2ETrXOWmjz0S/rPKqOgnjC2hqBUK/E6pFNmvFElCjLMvf6GYOoi4ixppkE2b
	TMa8RZ4PyiRFTNS1jV0cyyNpCOhwR/Kv3zLLvDSaMeNBdylypTmBZrQsbxC8S0fCdQz1UDSyIKW
	1AR2XYrSXwxyZCUSkey9Lg+ITCbpR9RB87qUtGttpyxJ+cUgy0Bv64RdmLmwm/kF47x/pWaUNk9
	NQQwngBu+sO7bK/yB3BLBaYEMpGuAmb6SWjeonJWn3c8nqh3U5qztyC/WQSfRjJsRtwEjvIUlF0
	7vUOdOwkXi6hz7QcW5+iaJ0IG3DgVljNQt4P/rbvPWcUpIAYlnD/1j1PQKc6eAM10+X6ZEEr3iU
	KFZ/q0Sf7F0EWmqUicwpgF/UIRkSvEMDLZy+CUeKsVGYNObCWbcSJUQJjiGe/eqmitJ0e9TQTl6
	cxYarZ/CDfPTXsQ==
X-Received: by 2002:a05:6a00:3c8c:b0:8e1:ee85:22f0 with SMTP id d2e1a72fcca58-8f0a2687e44mr1016797b3a.43.1797401531513;
        Tue, 15 Dec 2026 22:12:11 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f81a4sm3950754b3a.25.2026.12.15.22.12.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:12:11 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 09/17] tipc: link: validate numeric arguments
Date: Tue, 15 Dec 2026 22:04:22 -0800
Message-ID: <20261216061203.430016-10-stephen@networkplumber.org>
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

atoi() took "priority 5x" as priority 5 and wrapped "monitor set
threshold 99999999999".

Use get_u32() for the link properties, the broadcast ratio and the
monitor activation threshold.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 tipc/link.c | 31 ++++++++++++++++++++++++-------
 1 file changed, 24 insertions(+), 7 deletions(-)

diff --git a/tipc/link.c b/tipc/link.c
index f91c3000..e5653660 100644
--- a/tipc/link.c
+++ b/tipc/link.c
@@ -616,7 +616,8 @@ static void cmd_link_set_help(struct cmdl *cmdl)
 static int cmd_link_set_prop(struct nlmsghdr *nlh, const struct cmd *cmd,
 			     struct cmdl *cmdl, void *data)
 {
-	int val;
+	char *arg;
+	__u32 val;
 	int prop;
 	struct nlattr *props;
 	struct nlattr *attrs;
@@ -644,7 +645,11 @@ static int cmd_link_set_prop(struct nlmsghdr *nlh, const struct cmd *cmd,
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
@@ -751,9 +756,16 @@ static int cmd_link_set_bcast(struct nlmsghdr *nlh, const struct cmd *cmd,
 	if (method)
 		mnl_attr_put_u32(nlh, TIPC_NLA_PROP_BROADCAST, method);
 
-	if (opt)
-		mnl_attr_put_u32(nlh, TIPC_NLA_PROP_BROADCAST_RATIO,
-				 atoi(opt->val));
+	if (opt) {
+		__u32 ratio;
+
+		if (get_u32(&ratio, opt->val, 0)) {
+			fprintf(stderr, "error, invalid ratio \"%s\"\n",
+				opt->val);
+			return -EINVAL;
+		}
+		mnl_attr_put_u32(nlh, TIPC_NLA_PROP_BROADCAST_RATIO, ratio);
+	}
 
 	mnl_attr_nest_end(nlh, props);
 	mnl_attr_nest_end(nlh, attrs);
@@ -777,14 +789,19 @@ static int cmd_link_set(struct nlmsghdr *nlh, const struct cmd *cmd,
 static int cmd_link_mon_set_prop(struct nlmsghdr *nlh, const struct cmd *cmd,
 				 struct cmdl *cmdl, void *data)
 {
-	int size;
 	struct nlattr *attrs;
+	__u32 size;
+	char *arg;
 
 	if (cmdl->argc != cmdl->optind + 1) {
 		fprintf(stderr, "error, missing value\n");
 		return -EINVAL;
 	}
-	size = atoi(shift_cmdl(cmdl));
+	arg = shift_cmdl(cmdl);
+	if (get_u32(&size, arg, 0)) {
+		fprintf(stderr, "error, invalid threshold \"%s\"\n", arg);
+		return -EINVAL;
+	}
 
 	nlh = msg_init(TIPC_NL_MON_SET);
 	if (!nlh) {
-- 
2.53.0

