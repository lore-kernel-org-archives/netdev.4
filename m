Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797884768;
	b=1PN+5eYP1zxZeq4w1VixgmadNeumz+bapB/xtW+bLutPuGXX84OiQIQ6vRoGSV0oWQ3i
	 vNe6TarTmGljpdvIFrSHoaqrsdRMfHsaJORngy+6x+3iu1gyQ58QRRbViC6QJQcbOONrX
	 hq5HN+XO8RS4xWNpD9x4woBnAlxQgX9tqVNhOtP4tS2qeTzc0Y0GLX/Npte6Jn7RDLoFf
	 +6wSsXeX3N7JNumCls6OcYddx8fwQbKY85thF2cahWT7kGPlqMMkrBcwIdo2M5DQq7Aws
	 nTvVXTnWtlmR7Ojtft2DBsX5uGQAlwOyJkdowbqt0+R6M1NvVOW0qGQeRD2uKz+iVbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884768;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:X-Mailer;
	bh=mqszPXbXT7sU4kjo49G/QFXMUWr5bXzWl4784KfzCx4=;
	b=1jbszx+HGfxQ6lIPuUtz0rjuL09f/l5SYnr5u8Q8okvGhTedArGiUos8rCGCEXH48EAS
	 bsVsJKBSbZmogXNTxRCr9qLXQYhPzuqlP2wq7838WBdUjk5BNQ03jNyZAcEFlbQPmMkms
	 ynaaigexU74xBVd8SlVw5VJbFrxB7swqlsmxXt8ZFTgwt9kUC4vUBRJGI8jo4rcqlpiIr
	 GEjQ7xA6jwfiQ04vYZVfB1ZkE2FJbL5O2H4IkrZTBoY9VcjSvaB0SSqDUdng0kZ1hVacq
	 XSgRHkxmjBATL4RSkqanJZQGuTsUIway9vmhzBgvxmExCQin1n25wMam7XoHj/y6xAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=OpjVjuUa;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=MQoghtsq;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA502606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 20:26:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA502606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=OpjVjuUa;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=MQoghtsq
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 436187A01BC
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 15:26:07 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Mon, 21 Dec 2026 15:26:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797884767; x=1797971167; bh=mq
	szPXbXT7sU4kjo49G/QFXMUWr5bXzWl4784KfzCx4=; b=OpjVjuUaEwNql79f8M
	JT1gs0oR5XO4Zoycxbc+4aoNxONf1a+s4cqJ4ZoROVaSrye6Acd3u7vZjjFUCxsZ
	/5mTLWcnHMGm9JMA2EtiRAJ4ip78nlIQ9XGgp/tGArfPLCprAhxtBtsrJiTOU+Sb
	VVbxHYGAqraGx3qhIcmXOEwH8UL9Akl4j/Fc92HmLixFpTfB64849dY2euezJE2h
	OBbK80KRwekICYS5JX5goyubQe9bA80Tpn9pnas49FPg5qgfxY+uuWeNqnoMnlYt
	sEEYYefU+neABD01Gc00SULOOFfPguh0HlJ/E2WarkNTzlKXW5hT3ztpnaVKEiHJ
	KNbw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797884767; x=1797971167; bh=mqszPXbXT7sU4kjo49G/QFXMUWr5
	bXzWl4784KfzCx4=; b=MQoghtsqxLXJBse8dtbG6Lq6KBffuz3tzM/gSvLhxsXk
	d6speHDzbrR2sf4jEUz9UzurJqHyn5AOlFjPOXnHEiFPtdDWm7cN5cnAkcriti4z
	W6StjBO9/EZLJRY7AQZy2ATa5u1tMKSORZQCueKBUZVw3AznYj1a3QvwPhnbqlaV
	BFIz9TlT8SL1hVnTyFL3a0lUmGiEIoYDfuqvBXbrtMDZdX5TicAhRw1tiaPu/g9x
	V3xOtDggjPZcS3MXYeAQ+naroJJTHl+uzebkqKWXtIKDho/O0cpyTNhZkFFkHmjy
	aPMh7oJQ3iuBXCxxd/LJp1DSu5RBCKzet0vM1qgPuw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797884767; d=fastmail.com;
	mf=PGp1YW5sdUBmYXN0bWFpbC5jb20+;
	rt=PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:aHt2gDGsjb9SEjmhgoLIw/f6nN/Qk2NtJkUmKQMxAC7pl2d
	2blWD/lFcUZWk8kFm5NjOd6TtKB9psogDEjf4wMua9hJnC559ryFR3XvU36HKTck
	yba1AI8EjyF3jBkoIwN4adVLscxFDAWUt70NJO0/S3rJH9htdlAFtz7Yt0SthglN
	bLymWosYjdLKgNmDR9WnqkkPuyeE8B7RtJh34LQDKD5D/qGl3DAp9Xc6g5Wt1901
	fyDWH5ddWZzMp9cXWHlfXITznenR++QrFdUTE5AABv0pGO4AZj2ssS/8XhMySTe5
	S9H6y9wZZHWZha/Q5/nEtHA4OUsbErWGCGSPauw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:AaFXAf1rPZrNDcpGOYvziuTGAUN129XdlQmdubIQO+c=:4nq6JApBGdTovw3AL4rZt4S3axTUSiMb3iBCGdC8CTI=;
X-ME-Sender: <xms:Xospa7dlqJgzyxeEaN4-aJMRZWrViVzA2NHGBTz-Z8_5nmDyD0DrjQ>
    <xme:Xospa4Gf9txdnbjRea9vXXryWwQQZrB4A9ECiemKoZAooMv990e1eRoMzX5FGTrzU
    I9_gDPR_7Qcnc-QCdZBeoU54wqSgdqpoKPM_26MOoGnRTL7tJ0LXV87>
X-ME-Received: <xmr:Xospa81iTjSjL9BSR7iGD0EzTWsl3wLb3_6XMeXTPgO4llo-gWmyhooWtw6rspPn-b62piwtv3yOXT-Pzf8>
X-ME-Proxy-Cause: dmFkZTE8lnqCsZdPqjCKDZNZ9I6Tj8q0+Fy8JCIIM04NIQv299tjO/zMKzw25kAS//XPlq
    X5uI/BGF+t8gBhttnTbQrSizxZSysES6PJ6ZwsjtZIgUm3Xhd9FQyekFuIN3xb4zwGvv3v
    JRshPkRLwODzarjF2m5nR79m+kFgL/+cYPlFFL1nmyHo0pVKIWp5tby/nih5S3SElPqq5b
    mgYE4KV14PuSJed33oOxv/Fudpt/8LF3RJ7BuYUSIOyemzXW9dxJYvRM9c/0YhwxB+POfa
    Q/XsdBjpryqQHvBPggf9wYNji97qGGcruhWO3yHwMTsrVpC5QahGwVTXM6loqx9sfJUAjM
    1+XFSvf+i75audYG72V20RAFUrFlFrvHp8+TsiMK2/4nFpd0l+oE4NhWZPUzT0seguDWyJ
    MuPPM1kLkTXQerb4VkRjOiYW1tLVKkowDhONByfsW/NJtvYQWXn9ZEZDcafNLul0r15AGG
    TKlZdb8dkLbr7tI77Y5taMoRH4pjqkHLiNzVxJSsnhknUWmgJ8s8RxrRA1rTizgFkX/9lI
    P0u4hzUaeGkGGl96XTUyJPGadkGvdfgnqWH3x9sAedQuh2gMlhpOCX3tYcI69L/vyT59Vu
    u9GIuTVi2+6FCkPLsFiUcqGGCRiew6uU0bsFcRaTbByPCk7NbQtngvxk2NRQ
X-ME-Proxy: <xmx:Xospa4lpwRLvqYSQroHBQ-lZzshyh8Q7fkRW3dmNR8e0LkB6RNzz0w>
    <xmx:Xospa0_CjA7Xn2ZhGsjekRda4Zm7VjtYFj-kLsAmJIYOg6qu_a5SuA>
    <xmx:Xospa1oPUk8_TiRZzhHFpUT3NDC2rJXraNgBWpBmfVLzPKGKS1TI7g>
    <xmx:Xospa1mt7AhIVpImno0FnSgqUZbj0miS1i3qNUteu4yZ-1gYjXoxJQ>
    <xmx:X4spa-DnmswxhY3YXVmOLEZP1gvmfYccw5RDplavJjBDUVvHJMa8sRat>
Feedback-ID: i80b64ba7:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 15:26:06 -0500 (EST)
From: Juanlu Herrero <juanlu@fastmail.com>
Date: Mon, 21 Dec 2026 12:26:03 -0800
Subject: [PATCH net-next v3] selftests: net: make iou-zcrx area size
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
Message-Id: <20261221-iou-zcrx-area-v2-v3-1-ac5ae7991a85@fastmail.com>
X-B4-Tracking: v=1; b=H4sIAFuLKWsC/2WNwQrCMBBEf6Xs2ZUkams9+R/SQ5ps7YJNJImlW
 vLvhuJNmMtjmDcrRApMES7VCoFmjuxdgcOuAjNqdydkWxiUULVUokH2L/yYsKAOpHFWOJz6urW
 iEdpIKLNnoIGXTXkDRwkdLQm60owckw/v7WtWW//Tnv+1JRJF25tGHo21QlwHHdOk+bE3foIu5
 /wF1vb8Jb0AAAA=
To: netdev@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Pavel Begunkov <asml.silence@gmail.com>, 
 Mina Almasry <almasrymina@google.com>
X-Mailer: b4 0.13.0

Add -a to select the ZCRX area size in pages, defaulting to 8192.
Together with -d, this allows registration testing without traffic.

Cap refill entries at 32768 and round up to a power of two before sizing
the region, so non-power-of-two areas work without oversized rings.

Signed-off-by: Juanlu Herrero <juanlu@fastmail.com>
---
Changes in v3:
- Cap and round refill entries before sizing the region (Mina and Sashiko).

v2: https://lore.kernel.org/r/20261208-iou-zcrx-area-v2-v2-1-09bc714cdd00@fastmail.com
v1: https://lore.kernel.org/r/20261110-zcrx-dma-debug-registration-v1-1-48743ea61631@fastmail.com

Registration-only example (tested on ConnectX-7 with v2):

iou-zcrx -s -i "$IFACE" -q "$RXQ" -p 0 -a 131072 -d
---
 tools/testing/selftests/drivers/net/hw/iou-zcrx.c | 42 ++++++++++++++++++-----
 1 file changed, 34 insertions(+), 8 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/iou-zcrx.c b/tools/testing/selftests/drivers/net/hw/iou-zcrx.c
index 91b025a8771e1..2424ff6093e83 100644
--- a/tools/testing/selftests/drivers/net/hw/iou-zcrx.c
+++ b/tools/testing/selftests/drivers/net/hw/iou-zcrx.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <assert.h>
+#include <ctype.h>
 #include <errno.h>
 #include <error.h>
 #include <fcntl.h>
@@ -59,7 +60,8 @@ struct t_io_uring_zcrx_ifq_reg {
 };
 
 static long page_size;
-#define AREA_SIZE (8192 * page_size)
+#define AREA_SIZE (cfg_area_pages * page_size)
+#define RQ_MAX_ENTRIES 32768
 #define SEND_SIZE (512 * 4096)
 #define min(a, b) \
 	({ \
@@ -88,6 +90,7 @@ static int cfg_send_size = SEND_SIZE;
 static struct sockaddr_in6 cfg_addr;
 static unsigned int cfg_rx_buf_len;
 static bool cfg_dry_run;
+static size_t cfg_area_pages = 8192;
 static int cfg_num_threads = 1;
 
 static char *payload;
@@ -156,7 +159,7 @@ static inline size_t get_refill_ring_size(unsigned int rq_entries)
 
 static void setup_zcrx(struct thread_ctx *ctx)
 {
-	unsigned int rq_entries = AREA_SIZE / page_size;
+	unsigned int rq_entries = 1;
 	unsigned int ifindex;
 	int ret;
 
@@ -187,6 +190,8 @@ static void setup_zcrx(struct thread_ctx *ctx)
 			error(1, 0, "mmap(): zero copy area");
 	}
 
+	while (rq_entries < cfg_area_pages && rq_entries < RQ_MAX_ENTRIES)
+		rq_entries <<= 1;
 	ctx->ring_size = get_refill_ring_size(rq_entries);
 	ctx->ring_ptr = mmap(NULL,
 			     ctx->ring_size,
@@ -328,6 +333,7 @@ static void *server_worker(void *arg)
 	struct thread_ctx *ctx = arg;
 	uint64_t tstop;
 	int nr_conns;
+	int ret;
 	int i;
 
 	params.flags |= IORING_SETUP_COOP_TASKRUN;
@@ -336,9 +342,12 @@ static void *server_worker(void *arg)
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
@@ -574,9 +583,10 @@ static void run_client(void)
 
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
@@ -594,7 +604,7 @@ static void parse_opts(int argc, char **argv)
 		usage(argv[0]);
 	cfg_payload_len = max_payload_len;
 
-	while ((c = getopt(argc, argv, "sch:p:l:i:q:o:z:x:dt:")) != -1) {
+	while ((c = getopt(argc, argv, "sch:p:l:i:q:o:z:x:a:dt:")) != -1) {
 		switch (c) {
 		case 's':
 			if (cfg_client)
@@ -632,12 +642,28 @@ static void parse_opts(int argc, char **argv)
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

