Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753341;
	b=tdJIJvXoRO6KgCb5HkQ7EYqzVH1fIwwWMAPjE5JNMxYu4ikXkSy3/WskoFK1dGaX422l
	 oPziWcS2XvldrURKSfNpJhxDHwSupwma9yrhWzck2KZeT/a9idfdIbC1Ky6TkSFGLwsSv
	 HjXk91cBnRxIphJsdaBcM4odAGzJyO3f/9QPArBs+PBrjr1WtWp75ihNW3Xzxx50yRg8e
	 CqlQdyugp9lgXtWvTYhvnW3luhc9ZOirck/cFfkvbFb/CB0TnuFcnFfHKQwkzyIWnpXCi
	 khXIiIEiSRhaaRPgk4UtvlnU9DGN2aifk/zW/UlbXlv934jawfPsm1YKIyPvgnCLzOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753341;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:X-Mailer;
	bh=bjNczVMyQpG+j9byO9MlftEDuMMwj4M+1QO3pd1mDso=;
	b=1NlG//oXXa0hVPT572fZv0i40b6urMwnIfJLCRJSt/wRnAwbjGG/SYlOdf3rzxqo3Z73
	 H4m9DqiiMonvcsDtGTh2RDEZYMvSRzMutP4TaY99GKWpcGCbYaJuL3jrD/p50/bzNCcHG
	 HzX4lha+eWKmpdmBzSZ+nBTNuCqfeVJonovvE9VL25lG7wrgfcak5jdkYAgrsbD7pHBht
	 itc/NtLHPos8UKN6ibCwWFbDADSQs/4pS757JFuJ4nMwSX0lUpHlyR6GDfN3JzGqjg6Qh
	 l+8UXGvmx17XMUY9dTPBzJ7fW/gnS17bvFvfg8ZTVtZiN0mboRp3AMmDIhQ0T4L5TkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=dVStsIUm;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=npzTHtgj;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68748606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 18:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68748606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=dVStsIUm;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=npzTHtgj
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfout.stl.internal (Postfix) with ESMTP id BAD021D0029D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 13:09:00 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-07.internal (MEProxy); Tue, 08 Dec 2026 13:09:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1796753340; x=1796839740; bh=bj
	NczVMyQpG+j9byO9MlftEDuMMwj4M+1QO3pd1mDso=; b=dVStsIUmg+LnzmDZqq
	zNbUSKA+SxdKPifK5XbkTAxp4g0IOaq7r73ONyL2vRoR4xrNj9OS0j0BiKOIvpaX
	qAsxkxIzSlj0Dx0+hGC/9j8Vi6l7At7/mMRcE5C4fgrlpWY2c0J+ZUn9ixpakqlU
	DWxmiv93/+ECpD/QWB9D6KaLtXw9ytghYBM/2JrTzDWX4vzYUk4vQhaMX57B4Y3B
	UnEKOkpTIKDgOphwuokIE8ZggM+FrStFtly6L4bQCWA9ghRstrIe7pb2TOwNUq/+
	MmQ4Hdv2CkgpcRPgRNfWIlFpJAF+z5+SVOugQy4X+xbxy1pUGGTqWCaqIPLyqmO9
	gLag==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1796753340; x=1796839740; bh=bjNczVMyQpG+j9byO9MlftEDuMMw
	j4M+1QO3pd1mDso=; b=npzTHtgjY7O7ElzXGW2ACYj0QTm+yV0EgnvkPPHMOreZ
	T7y6tYThpobBE8qY+S9ELoUSXZ58M04EreSLFdQundutxxPzz0auSNmhw3Oe1NDB
	XgNt/RQOBuok9ConQkrPMxRohc/5TLSTdPXLZ9p7AUn3q9Wp1oAQgdQCBYblONQg
	MIANRly0cD+aUne0KSrxEVcw7zA7fDHvBHjJP+0ObgbCVXCSe2DYS/LkM9e0z3nQ
	4j6wUNi3xMXvOPLMv1VQxrJpv7W6eB3iVT+4OG/v0TmHGzBZpzswpWj7wyl2MmUn
	x2gFEeIsZGG68i10gFKSmxbxsDWBAbOEqiQlL7ZhPw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796753340; d=fastmail.com;
	mf=PGp1YW5sdUBmYXN0bWFpbC5jb20+;
	rt=PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:cVWTkHqi421FVBhPL3iQ1vj0q2dT2P+rXxbOyiU6UClud79
	NVCL508ESRtWu3YsVF48epGMAGg9qJ4J3/+y9u/Cn9OsvikLUJUINoqNwGFZHEiH
	aBX/hpcf3s2mSgOKWGCwG7KtOK1Ov9pi5sx0330XhDmLq6qI8rG5OPv6Sq7dQI8D
	6pfU67QmgmwD7KicXwx6Mrxin5NYmoiZ+HOEvYU+ZKNnP5xdgP/5f62ZlpEFL39a
	3KFvlwkQMX1akMM/8N7Tr2jJsaD6RIi/zcR3LcL6G6V/KXMLOYFXs6YFKCY1FG5o
	ejGSnpWS6GsnvQKooPceNCA6OvHIcl492SbIsGw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:u5UAPsBEdBYb5QGj6nDDeqQnBe6xHXyeLiByEQ+Xgr4=:LPqQx4PQ3jG9uHJphjrvp7yS1pqnB6fqpoBTx3yfou4=;
X-ME-Sender: <xms:vEcYa87W06UkXNCTAT7CempvJAYmS2vpAVB_GdklkaPK1PbckTHG_g>
    <xme:vEcYa0xwRLMhFNYiNEoUpS73jltl1YW6yxySQgqA42dn9gvHYhX2A8_xlaFvLis7d
    YC63tUIiFq97SWrVfP0Kcn37Ait42lBpa7-1xasax3_lsWwha84CqlI>
X-ME-Received: <xmr:vEcYazyrKuL1DQfaDWdbNGKOtlFE7ZgA9jiwA3mpSrKcaSyeYvk3K6fDeuqFn_oC60rHzKf1hWzGTOoexEo>
X-ME-Proxy-Cause: dmFkZTGuV1btPi+IXRGB0ZgyNGnjripts5uDEXfyDVJbz1PJ8lu6AuVPQVwXEsvoZDX46R
    XNU5AMgkSCfpooatBQKc6E/mYtlk+O531wwtE7pI2hNT486y/vFEeN7sRWmYkv6bdQ1UgB
    kdZufiT8pn77aupX4aR6PrtiHxnlRBjrj8eP2rUhoXm+FObVPRPyin0C3cI94Af5/vNv3x
    1z6Gptf5TcL75Edp2bdnEnWFONWdx3hIfEkDZMtNuobTKJhrIBqb6tkTLwdjPlyeYSacap
    UJSZGs2xXuW2i7KgyKQ0dILcXsPPa1gw/rdBg2kjZEyvJ/rBmgpiy5TgbD0TvldYvhl+pE
    Fwwoc2Az2CLnR5oL7KX9YmPd5ZfllEgxyGK9Udd9qq01ksMVa4//kzU8zm94eVlIxxCvfL
    oyQBi8kQiCYFlJ9pfn4nXETR3lsAg645Xfx0fdGTBN/uWdZ5Fi1rlrL5ODJHK/zfnUgAaW
    QiX1YCkzEWvguY6F8UT2rIiRsv8n9Xc/V2UlBgLEjPFwi6WnRpSEFwRfPV2GaN3tSxRUrL
    KeiFxO5BjYfIbezgPUejJpYrJgRw4qzJE8MfPxkO12O5/MdT/2IYMRkDStrS2YV+jR9dch
    n1+tTiub+h57xyVIYXiYY0ZUwGeiNDkZLI9bCEuBbww4p6RTuXdY8z7ZGtlA
X-ME-Proxy: <xmx:vEcYa8z68woeYHU-s3riIRrKVxS2sXyAJPM82hjj-bh9z4XnZ264sA>
    <xmx:vEcYa9bNWi7GxKBVij_ftSLbBYFAAQ5tCTw47vu0BiPI2afxpcFXUw>
    <xmx:vEcYa9VB3Krd4xlIXJg8dYYAsj05fZhsT70ZICA8JYQVmLkJ1Ow0aw>
    <xmx:vEcYa7itgl-gbE2T8DpOKe0GdpoAn-ANeccCsNiQ_waxExukl-pVxw>
    <xmx:vEcYa4K5THEpRU5bK0iFaS6cjXvA39iWcBffgs0KIjyfDO9WRwVUgpXJ>
Feedback-ID: i80b64ba7:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 13:08:59 -0500 (EST)
From: Juanlu Herrero <juanlu@fastmail.com>
Date: Tue, 08 Dec 2026 10:08:59 -0800
Subject: [PATCH net-next v2] selftests: net: make iou-zcrx area size
 configurable
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-iou-zcrx-area-v2-v2-1-09bc714cdd00@fastmail.com>
X-B4-Tracking: v=1; b=H4sIALpHGGsC/x3MQQ5AMBBA0avIrE1SkyBcRSyqBrMpmSKNxt01l
 m/xf4LAKhygLxIo3xJk9xlUFuA261dGmbOBDDUVmRZlv/BxGtEqW7wJl3pqutm0xroKcnYoLxL
 /5QCeT/QcTxjf9wN18ViLbAAAAA==
To: netdev@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Pavel Begunkov <asml.silence@gmail.com>, 
 Juanlu Herrero <juanlu@fastmail.com>
X-Mailer: b4 0.13.0

Add an -a option for selecting the area size in pages while keeping
8192 pages as the default. Combined with the -d option, it allows
registration testing without running traffic.

Signed-off-by: Juanlu Herrero <juanlu@fastmail.com>
---
Standalone v2 of the selftest option previously posted with the DMA-debug
series.

Changes in v2:
- submit as standalone patch on net-next.
- Keep the CQ at least as large as the 512-entry SQ for small areas.
- Reject missing option arguments and unknown options.

v1: https://lore.kernel.org/r/20261110-zcrx-dma-debug-registration-v1-1-48743ea61631@fastmail.com

Example registration-only run as root, with hardware GRO and TCP
header/data split enabled and the RX queue excluded from RSS:

  iou-zcrx -s -i "$IFACE" -q "$RXQ" -p 0 -a 131072 -d

This exited with status 0 on ConnectX-7 (firmware 28.48.1000), using a
7.4-based kernel and 4 KiB pages (512 MiB area).
---
 tools/testing/selftests/drivers/net/hw/iou-zcrx.c | 37 ++++++++++++++++++-----
 1 file changed, 30 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/iou-zcrx.c b/tools/testing/selftests/drivers/net/hw/iou-zcrx.c
index 91b025a8771e1..06a9bf8581ad6 100644
--- a/tools/testing/selftests/drivers/net/hw/iou-zcrx.c
+++ b/tools/testing/selftests/drivers/net/hw/iou-zcrx.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <assert.h>
+#include <ctype.h>
 #include <errno.h>
 #include <error.h>
 #include <fcntl.h>
@@ -59,7 +60,7 @@ struct t_io_uring_zcrx_ifq_reg {
 };
 
 static long page_size;
-#define AREA_SIZE (8192 * page_size)
+#define AREA_SIZE (cfg_area_pages * page_size)
 #define SEND_SIZE (512 * 4096)
 #define min(a, b) \
 	({ \
@@ -88,6 +89,7 @@ static int cfg_send_size = SEND_SIZE;
 static struct sockaddr_in6 cfg_addr;
 static unsigned int cfg_rx_buf_len;
 static bool cfg_dry_run;
+static size_t cfg_area_pages = 8192;
 static int cfg_num_threads = 1;
 
 static char *payload;
@@ -328,6 +330,7 @@ static void *server_worker(void *arg)
 	struct thread_ctx *ctx = arg;
 	uint64_t tstop;
 	int nr_conns;
+	int ret;
 	int i;
 
 	params.flags |= IORING_SETUP_COOP_TASKRUN;
@@ -336,9 +339,12 @@ static void *server_worker(void *arg)
 	params.flags |= IORING_SETUP_SUBMIT_ALL;
 	params.flags |= IORING_SETUP_CQE32;
 	params.flags |= IORING_SETUP_CQSIZE;
-	params.cq_entries = AREA_SIZE / page_size;
+	params.flags |= IORING_SETUP_CLAMP;
+	params.cq_entries = cfg_area_pages < 512 ? 512 : cfg_area_pages;
 
-	io_uring_queue_init_params(512, &ctx->ring, &params);
+	ret = io_uring_queue_init_params(512, &ctx->ring, &params);
+	if (ret)
+		error(1, -ret, "io_uring_queue_init_params()");
 	setup_zcrx(ctx);
 
 	if (cfg_dry_run)
@@ -574,9 +580,10 @@ static void run_client(void)
 
 static void usage(const char *filepath)
 {
-	error(1, 0, "Usage: %s (-4|-6) (-s|-c) -h<server_ip> -p<port> "
-		    "-l<payload_size> -i<ifname> -q<rxq_id> -t<num_threads>",
-		    filepath);
+	error(1, 0, "Usage: %s %s %s %s", filepath,
+	      "(-s|-c) -h<server_ip> -p<port>",
+	      "-l<payload_size> -i<ifname> -q<rxq_id>",
+	      "-t<num_threads> [-a<pages>] [-d]");
 }
 
 static void parse_opts(int argc, char **argv)
@@ -594,7 +601,7 @@ static void parse_opts(int argc, char **argv)
 		usage(argv[0]);
 	cfg_payload_len = max_payload_len;
 
-	while ((c = getopt(argc, argv, "sch:p:l:i:q:o:z:x:dt:")) != -1) {
+	while ((c = getopt(argc, argv, "sch:p:l:i:q:o:z:x:a:dt:")) != -1) {
 		switch (c) {
 		case 's':
 			if (cfg_client)
@@ -632,12 +639,28 @@ static void parse_opts(int argc, char **argv)
 		case 'x':
 			cfg_rx_buf_len = page_size * strtoul(optarg, NULL, 0);
 			break;
+		case 'a': {
+			unsigned long long area_pages;
+			char *end;
+
+			errno = 0;
+			area_pages = strtoull(optarg, &end, 0);
+			if (!isdigit((unsigned char)optarg[0]) || errno ||
+			    end == optarg || *end || !area_pages ||
+			    area_pages > UINT_MAX ||
+			    area_pages > SIZE_MAX / page_size)
+				error(1, 0, "invalid area page count: %s", optarg);
+			cfg_area_pages = area_pages;
+			break;
+		}
 		case 'd':
 			cfg_dry_run = true;
 			break;
 		case 't':
 			cfg_num_threads = strtoul(optarg, NULL, 0);
 			break;
+		default:
+			usage(argv[0]);
 		}
 	}
 

---
base-commit: d61ae230f2f0abf745283676f206950e8e545bf8
change-id: 20261207-iou-zcrx-area-v2-f5b69d070ac1

Best regards,
-- 
Juanlu Herrero

