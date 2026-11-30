Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065881;
	b=M1UK70L4jV9ZwJVsJeltmNhbGyruQAV3gT/06N197cXqXgvWRif599roa7ZhCAUNgcCU
	 Jq4ljEPNch+vVqRuu2EMPqB/PeevH1lm6BfdRKQsVSG3O8oKh+f+ASFk21fwKEy8jh6PD
	 aLOsBpOwpKfLdf8BKmJk/mfWOJUf05tqrXWSc8L1XhCEj2DPvCdvKBtpi5E6Z3Vjx/6za
	 nhMB3KCekdeQCQL4zKZbL+VuhhZy5NRJhbmdUMbV9P5DAQCsmVr4dxpV6wB6ApK7tOuNP
	 BniPWdjo+VL+hYIcWapTPQVHSanaYtK5olJaL5ZH3RHditYeRf3ov8FAXEVSbf7CTOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cu6KAHqkTSC+3hwUYHOoXy5cK5jiPsowPFw6YhPlR00=;
	b=wM6mEGeV8tfDMQCveaUG0SdOlrt4QVv7XHUdTLr2LEm4cA8fCcKCs1HLUM8jrTUtq29l
	 tjhUUQPmnD4g5kBKML8uV28o1RI3nSBiGQGvV9AOaHuHSkovwqVj0fmtCTpZxQcLRu4Ae
	 pZ8/5yz6t+aJABwMRbs+9NFragn9R1XLrtqGy7c+2wfsSOAReSP8wWYN0y3un3qC71dsk
	 XU0YnMoW4vDMraAgnPQ3x3v7vV/7iEh02ucuQ5Mi2zZIWo3uQzZnuPrAOKoHaffbd4xxf
	 SPy40GHDGV2wYnv9Rta6Zn+WYGmSD5V+mUE/svBhIAyJPVnCWsfuL//4lettSxiv9ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=X+LnJRRe;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788C6606A32C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 19:11:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 788C6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=X+LnJRRe
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so1383096a91.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:11:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796065881; x=1796670681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cu6KAHqkTSC+3hwUYHOoXy5cK5jiPsowPFw6YhPlR00=;
        b=X+LnJRReOwelxV0K2xm1xeuR8MDBy+PM5hCwrQbZPasna+jptqB/aXYeFTHpIBvrzV
         oupVwm6jSySo23XpKNF6nxFyXI8LLbL9JS++6SYhX0nK+nkFvBXwY8KC2L5eg+SiJD0B
         WKgi7unFagKhZWjGkvf8HcuPayvs6eI6fvESGxcjYf9oYo/RWubymXeWlz7phBA0UkRX
         HA8be4uD/bw5bZ99B8+Sp7yJvhED6gT42hwHTib0cMB6LC2BubeO7OH4HIqgVrr59Cw7
         y2vEW4QqqdnIw8lDGLBOPbkH1DijZLD8HqsBVj7ZlxlQEbI1GLyIFjVhd7ctFWU/nXaN
         dwSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796065881; x=1796670681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cu6KAHqkTSC+3hwUYHOoXy5cK5jiPsowPFw6YhPlR00=;
        b=cta61Od6bIHYPjmw7iKtxr9r009eQlPEDaF4HdFjvVIm41dowKblRQxNbkALBEy6pn
         MfaNXK44nsZ++P10oo4lESuw3RnYPaCZce2NXhsJEq1ddBYqLU/ot/PqYioj+ENAUSVD
         Cnc0gPVs+nQf3S/LwksxIDEEQGfBjbaH3HEFs/NJF0SPD+Oaw1WF42jRrFPMJNtoItez
         XILiPTsKwkof14pGyYdxR7wHTB7dmrp4yKcwcuDAcYkyGT1Xpn770CkiMo3RzI6ufaj6
         4etKxp8YULEoNgrIkugSL2XtOuoJuK0c9urZvt0JzNR1lT3QKaErj6bdaXkC2OKQBxh4
         7uRw==
X-Gm-Message-State: APuU4Z8/Vtibot2PFVQBk9hVFgEzwZt0ICTfGPwtUDH1J4E8c2si9t4R
	oCB+qpUF7zyg3t4lRdFmnqiWF38YLAL9za1z+iPaLdM6eloPSAyBnUQ9aVFjM1PqhrcO1Hsz4U6
	q52/q
X-Gm-Gg: AZFdTZdLnMfmMq4gl2m5h37LJdXJeN1RnJxTLGmQ+n0f2yaq+/SVSzg/oJEhUul5H1Z
	CVinkJQ654CZwvvTjN8DTSsHjMBH6XA22EF5iIcvR7gqmVrcc1KKS6WrX0e7HUJoVQSLs1UYC1+
	0r3Pk+TxVZ9oHyiLZy2nB/1VTKc50UjjY4ts4+vD/nWoFjgLJueDtccGwwZCDGjD1UNZhTic+mV
	cLMk+6ZmSSQ6O94Lc1/6/G/qw1qGKOzqCHNBMk5oM8sD7/jmTjHZDbXtTVMufkRHWvhX5YtnMOF
	sTeTaw9Gf0Dl5S3B+avUemN2la4TrxOPoq4mPRudamd1D3NFT5WSFGx6VFlvZrgBuXBlYoRPnNA
	HtIOWFAkKpmnWPGvHDVuLje6O1UkMjf3BjHl8/8XIPvbQfIjOntMfN0K55zxckbf8C78GCPffZk
	qJKzc3Av6NlygYc+1BpncL7maNFTkeHbSP9g29a/dzQurkW+lyuO7sVHnS8ZDDOM9QO9yVzMxsY
	XHKUG/k2S8YZFgQ1MAXuiqMMqU431x0GvMi00tAT1AdBvCrEF38hTICS7ijrWg0MaUVhpZwvl7Q
	CJ0daWOc1k1Q3u+TKnVllI2qoXrt2eUo6ZAmCBkEw8k9MLze236xmS/SsNt0u0X5UN5U
X-Received: by 2002:a17:90b:2e47:b0:3b4:eb3:a34e with SMTP id 98e67ed59e1d1-3b41c8fe15emr31442214a91.21.1796065880830;
        Mon, 30 Nov 2026 11:11:20 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm55591195a91.3.2026.11.30.11.11.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:11:20 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Leon Romanovsky <leon@kernel.org>,
	bridge@lists.linux-foundation.org
Subject: [PATCH iproute2-next 08/10] bridge, devlink, rdma: rename shadowing locals
Date: Mon, 30 Nov 2026 10:47:09 -0800
Message-ID: <20261130184752.545119-9-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130184752.545119-1-stephen@networkplumber.org>
References: <20261130184752.545119-1-stephen@networkplumber.org>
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

print_mdb_entry() declares unsigned int ifindex for the entry's via
interface, shadowing the bridge port parameter of the same name.

devlink opens a local handle named rth and iterates version attributes
in a local named version, shadowing the global rth and the version[]
string from version.h.

rdma's main() keeps its option state in locals named show_details,
show_raw and oneline, shadowing the globals of the same names that it
never reads.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 bridge/mdb.c      |  6 +++---
 devlink/devlink.c | 16 ++++++++--------
 rdma/rdma.c       | 20 ++++++++++----------
 3 files changed, 21 insertions(+), 21 deletions(-)

diff --git a/bridge/mdb.c b/bridge/mdb.c
index 112deeb9..ccaf41da 100644
--- a/bridge/mdb.c
+++ b/bridge/mdb.c
@@ -279,11 +279,11 @@ static void print_mdb_entry(FILE *f, int ifindex, const struct br_mdb_entry *e,
 			   rta_getattr_u32(tb[MDBA_MDB_EATTR_SRC_VNI]));
 
 	if (tb[MDBA_MDB_EATTR_IFINDEX]) {
-		unsigned int ifindex;
+		unsigned int via_ifindex;
 
-		ifindex = rta_getattr_u32(tb[MDBA_MDB_EATTR_IFINDEX]);
+		via_ifindex = rta_getattr_u32(tb[MDBA_MDB_EATTR_IFINDEX]);
 		print_string(PRINT_ANY, "via", " via %s",
-			     ll_index_to_name(ifindex));
+			     ll_index_to_name(via_ifindex));
 	}
 
 	if (show_stats && tb && tb[MDBA_MDB_EATTR_TIMER]) {
diff --git a/devlink/devlink.c b/devlink/devlink.c
index b6b24b49..c839e92a 100644
--- a/devlink/devlink.c
+++ b/devlink/devlink.c
@@ -846,13 +846,13 @@ static int ifname_map_rtnl_init(struct dl *dl, const char *ifname)
 		.i.ifi_family = AF_UNSPEC,
 	};
 	struct rtattr *tb[IFLA_MAX + 1];
-	struct rtnl_handle rth;
+	struct rtnl_handle drth;
 	struct ifinfomsg *ifi;
 	struct nlmsghdr *n = NULL;
 	int len;
 	int err;
 
-	if (rtnl_open(&rth, 0) < 0) {
+	if (rtnl_open(&drth, 0) < 0) {
 		pr_err("Cannot open rtnetlink\n");
 		return -EINVAL;
 	}
@@ -861,7 +861,7 @@ static int ifname_map_rtnl_init(struct dl *dl, const char *ifname)
 		  !check_ifname(ifname) ? IFLA_IFNAME : IFLA_ALT_IFNAME,
 		  ifname, strlen(ifname) + 1);
 
-	if (rtnl_talk(&rth, &req.n, &n) < 0) {
+	if (rtnl_talk(&drth, &req.n, &n) < 0) {
 		err = -EINVAL;
 		goto out;
 	}
@@ -890,7 +890,7 @@ static int ifname_map_rtnl_init(struct dl *dl, const char *ifname)
 
 out:
 	free(n);
-	rtnl_close(&rth);
+	rtnl_close(&drth);
 	return err;
 }
 
@@ -4411,18 +4411,18 @@ static int cmd_dev_reload(struct dl *dl)
 static void pr_out_versions_single(struct dl *dl, const struct nlmsghdr *nlh,
 				   const char *name, int type)
 {
-	struct nlattr *version;
+	struct nlattr *ver_attr;
 
-	mnl_attr_for_each(version, nlh, sizeof(struct genlmsghdr)) {
+	mnl_attr_for_each(ver_attr, nlh, sizeof(struct genlmsghdr)) {
 		struct nlattr *tb[DEVLINK_ATTR_MAX + 1] = {};
 		const char *ver_value;
 		const char *ver_name;
 		int err;
 
-		if (mnl_attr_get_type(version) != type)
+		if (mnl_attr_get_type(ver_attr) != type)
 			continue;
 
-		err = mnl_attr_parse_nested(version, attr_cb, tb);
+		err = mnl_attr_parse_nested(ver_attr, attr_cb, tb);
 		if (err != MNL_CB_OK)
 			continue;
 
diff --git a/rdma/rdma.c b/rdma/rdma.c
index 253ac58b..9d775478 100644
--- a/rdma/rdma.c
+++ b/rdma/rdma.c
@@ -100,10 +100,10 @@ int main(int argc, char **argv)
 	};
 	bool show_driver_details = false;
 	const char *batch_file = NULL;
-	bool show_details = false;
-	bool show_raw = false;
+	bool details = false;
+	bool raw = false;
 	bool force = false;
-	bool oneline = false;
+	bool single_line = false;
 	struct rd rd = {};
 	char *filename;
 	int opt;
@@ -121,16 +121,16 @@ int main(int argc, char **argv)
 			++pretty;
 			break;
 		case 'd':
-			if (show_details)
+			if (details)
 				show_driver_details = true;
 			else
-				show_details = true;
+				details = true;
 			break;
 		case 'r':
-			show_raw = true;
+			raw = true;
 			break;
 		case 'o':
-			oneline = true;
+			single_line = true;
 			break;
 		case 'j':
 			++json;
@@ -157,11 +157,11 @@ int main(int argc, char **argv)
 	argc -= optind;
 	argv += optind;
 
-	_SL_ = oneline ? "\\" : "\n";
+	_SL_ = single_line ? "\\" : "\n";
 
-	rd.show_details = show_details;
+	rd.show_details = details;
 	rd.show_driver_details = show_driver_details;
-	rd.show_raw = show_raw;
+	rd.show_raw = raw;
 
 	err = rd_init(&rd, filename);
 	if (err)
-- 
2.53.0

