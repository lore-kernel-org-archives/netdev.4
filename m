Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401529;
	b=Oz+qXAXboXsMvNjEz3feE9zyaCPi0DqBNITxg4Yn28txIjht61LQVlh2FFtw+up6zNpN
	 5Y/vajMP0Y2VfTa77N1xaEm+MPVOsgi6tofmHB1ydJ6B47DIwytA2/7mc7585QIbi62BZ
	 OTwYysiLU8iHOPtyUmR+EgiGsB3FoR+U31RRfzFNEYJ45/aEkUMJnb6MrOHT8uAkljGT9
	 SBff9eV4hKqtZ8RdnFQF4CvOsFojIyGzSJLsAm5+vdEAJTmILnA9nXVWhEeyzpjNJZwPc
	 lngePBKYwRJtV/9GfEVAEnNDQ/fXEzLvsvuXYeqzDiHXGGmQt6BdC9cwJoACxiPHeug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qdyAeFdbaDuROk8o1OisHoEM7SBchwTxDffrkS8xPzM=;
	b=OcAM/+iLYIughc3BwDnLLwAdODSM/BRiFch5eFy6/P9axcPZPqfC78aqW0zuE4Cn7+gL
	 eGO443l7CFYg9CCJDyzBJ21G4FmWvcGWRqS+jkYjafX8hfMjGmvFZ7n+gof4IAPXm+UDL
	 /gCUsfXucbD97TjfjEmtulU6B0i7RFGHK8LFBhQCJKkWaqH6wVLHI2p+iocu97PFA7LVP
	 dxgIk3587Fxmo0AT/SANRspjgzQ8Fa43m8M+oaxBoFgi9/OXCwEARg9uo8Btd3+0u2zZg
	 pQvF53N1L8MV5GqmdYFkDgx7pE9mM1RBMm56kQyjPDmSoQf4MYR/ZBUndICWPjQYFIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PbgUKBfI;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D64606A329
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04D64606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PbgUKBfI
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b2382bf051so853882b3a.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:12:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797401528; x=1798006328; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qdyAeFdbaDuROk8o1OisHoEM7SBchwTxDffrkS8xPzM=;
        b=PbgUKBfIfLA0HGh6/sPyeV5IwJ7A5ghAjYVxXA1qz7H4WqF7Guxkkta8zdqWb3W1AX
         gs9efz1ecblhn30RtC53lionYplmUQc88TuLMM3VI3cxhB9QVRYUbeKP+NNjIEhCELYn
         r0qGwKZabRr3PFko8yU4hYZ3RL1SfNrEyJz2clS7jAwZNlghBM2bFrI6JXakf7HIDyNY
         t415Oy4GwuBl1tla8RSeKvYhxenob2LjIOdLqaGYS8QPE4n75jd4Lab6kBLGt9ZTCetR
         LZ21gkaFxwpDSRRcYWPtpERduVdQkKza449vMwctNJo0REId6YDEGrIH6EjHO+Xt1DU8
         oTSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401528; x=1798006328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qdyAeFdbaDuROk8o1OisHoEM7SBchwTxDffrkS8xPzM=;
        b=pmbhVR0FhcDE3jZxC37kYf7zaeU/JYK5XT5QXvXBzSxEaDolunnhL9jM19Ogc70jnW
         QfiNZ/suqy4mNFDnRRX04GaTAWedXZGh/jH6QBXSLpPFX5q2CCHk5LOnB4+3bHtGCejv
         gICLkdx8wZU2j4/qbfXcdqtIYdTTvHkVndOOwvLpOUr3/QB/8cJ+p6gtRrtqvwwDXc1D
         2BRLUaHcM9nIPVlLEOlk6b1gbmquLJbK8zCBsg3R18JFx8wAROvnZWkiSdjTU8n3mKlU
         QJB+9bOyR+CIV+SD7JlB7DFDP7fJh39TTXfQyzgRChQzEs3leXpPGbRc6E++lOek+Iua
         KUSQ==
X-Gm-Message-State: AB4q+uGK8b7V2cEsPzWi4wlBhde3VIzbcbBKrqi/ODNVpZ8kIbi1AzNv
	fHyBytZrhKs+CWRQPW3izulMbD9tO3DAOYE13arVD7fgEeWw6A0Ev/qyvAlLfdGPU3wlTdxyBIY
	QepMEzHA=
X-Gm-Gg: AZFdTZc2d0kA8UTJJbjbPAJkssNf2hSZ/rsB+p3LUPtaKvLYmbj6xmeAHmyNZG+wNS4
	tBIUoAl3Q78Lb/fmnaab9K9JCqomY00jjrVIYZ9gA1lRb4STt2hFYOkHJlAlh/0J4mkSAYogDou
	eWmaBFHgRU9ps6qBvytBIm+OLOJpJWeKodcSn/x7rvO/4WT2DPlA23b2DBlocUq3GuZKL5mhFW1
	B9RwBhSJlEapK5KBThXb3GxDqEKTwb9IOS+Uquf2mVNFV95fML4xNsMk6k7fsINXjtBeq/Jw92q
	QEAH50TZNs0SJwTCdb5mtYHdWI/ov3+qAt8r9O+NFhONqCs/Z3c7w9dGkuZfTwxMwKVCqr6ASI9
	foYSVFWR99ixdGtNXmaPvNyv4HTto5m5FF3b8rkVr/MLqKn8mf0gPgeZhKgOYDtDop9vWxqx+4Y
	RPSX86lEPa8B2HtJsmtbCF+GpZV6lzq5F0dinYfRN4rPCCY9qI72xSUshlBTp2hElX1fcQHrMJd
	U+g5+d+3TYUykjceHkXJnb/C4w/W/H27ov2d3FqGwVU1VmzGHkhpuux0wTpE57ZeLZl9U/F4dZZ
	LOws6ydXIFUlBfuSn5286hwwGkBJHAA7KYlkr/b9CONFixgf4ny1plIsrm9wqoIGiafSCFWYBDD
	iC8phu1b+MAALKg==
X-Received: by 2002:a05:6a00:2e85:b0:8a0:76ea:36a2 with SMTP id d2e1a72fcca58-8f0a3708154mr1016794b3a.54.1797401528054;
        Tue, 15 Dec 2026 22:12:08 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f81a4sm3950754b3a.25.2026.12.15.22.12.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:12:07 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 04/17] bridge: mdb: validate VLAN ID arguments
Date: Tue, 15 Dec 2026 22:04:17 -0800
Message-ID: <20261216061203.430016-5-stephen@networkplumber.org>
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

atoi() took "vid 7x" as VLAN 7 and wrapped out of range values.

Use get_vlan_id().  The vid locals are only assigned to the __u16
br_mdb_entry.vid, so make the type match.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 bridge/mdb.c | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/bridge/mdb.c b/bridge/mdb.c
index ccaf41da..faeb4c63 100644
--- a/bridge/mdb.c
+++ b/bridge/mdb.c
@@ -444,6 +444,7 @@ int print_mdb_mon(struct nlmsghdr *n, void *arg)
 static int mdb_show(int argc, char **argv)
 {
 	char *filter_dev = NULL;
+	__u16 vid;
 
 	while (argc > 0) {
 		if (strcmp(*argv, "dev") == 0) {
@@ -455,7 +456,9 @@ static int mdb_show(int argc, char **argv)
 			NEXT_ARG();
 			if (filter_vlan)
 				duparg("vid", *argv);
-			filter_vlan = atoi(*argv);
+			if (get_vlan_id(&vid, *argv))
+				invarg("invalid VLAN ID", *argv);
+			filter_vlan = vid;
 		}
 		argc--; argv++;
 	}
@@ -706,7 +709,7 @@ static int mdb_modify(int cmd, int flags, int argc, char **argv)
 	char *src_list = NULL, *proto = NULL, *dst = NULL;
 	struct br_mdb_entry entry = {};
 	bool set_attrs = false;
-	short vid = 0;
+	__u16 vid = 0;
 
 	while (argc > 0) {
 		if (strcmp(*argv, "dev") == 0) {
@@ -725,7 +728,8 @@ static int mdb_modify(int cmd, int flags, int argc, char **argv)
 			;/* nothing */
 		} else if (strcmp(*argv, "vid") == 0) {
 			NEXT_ARG();
-			vid = atoi(*argv);
+			if (get_vlan_id(&vid, *argv))
+				invarg("invalid VLAN ID", *argv);
 		} else if (strcmp(*argv, "src") == 0) {
 			NEXT_ARG();
 			src = *argv;
@@ -868,7 +872,7 @@ static int mdb_get(int argc, char **argv)
 	struct br_mdb_entry entry = {};
 	struct nlmsghdr *answer;
 	bool get_attrs = false;
-	short vid = 0;
+	__u16 vid = 0;
 	int ret = 0;
 
 	while (argc > 0) {
@@ -880,7 +884,8 @@ static int mdb_get(int argc, char **argv)
 			grp = *argv;
 		} else if (strcmp(*argv, "vid") == 0) {
 			NEXT_ARG();
-			vid = atoi(*argv);
+			if (get_vlan_id(&vid, *argv))
+				invarg("invalid VLAN ID", *argv);
 		} else if (strcmp(*argv, "src") == 0) {
 			NEXT_ARG();
 			src = *argv;
@@ -963,7 +968,7 @@ static int mdb_flush(int argc, char **argv)
 	struct br_mdb_entry entry = {};
 	unsigned short state_mask = 0;
 	bool set_attrs = false;
-	short vid = 0;
+	__u16 vid = 0;
 
 	while (argc > 0) {
 		if (strcmp(*argv, "dev") == 0) {
@@ -974,7 +979,8 @@ static int mdb_flush(int argc, char **argv)
 			p = *argv;
 		} else if (strcmp(*argv, "vid") == 0) {
 			NEXT_ARG();
-			vid = atoi(*argv);
+			if (get_vlan_id(&vid, *argv))
+				invarg("invalid VLAN ID", *argv);
 		} else if (strcmp(*argv, "src_vni") == 0) {
 			NEXT_ARG();
 			src_vni = *argv;
-- 
2.53.0

