Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934663;
	b=nRRrWAJY5jvycCRjmDyWU1Eg/Nsgwcj/0CpQ8T6cfvHWGuv/WqQnmiCIe5+PPjWmwZMq
	 L4CmpLgffTShSVnzDMCWdBYT3bsJlzhuDPbx4yjdEBG/iCw+EAP602r+0qcxnQ9XsiOlC
	 xD7sqLMcxKxF4btBRWeDrUyNTtH+iOIpsRQgZ4obcM9/NS2uGewcrb7LEjaaOoFCMDXzG
	 Om+7DqUGooNcfokk0auEbWPUtsJlgaZuvfisiztECsAow2t2zU0JiEKUqhP+Kr1XboksC
	 JJOiAbFvao6fnyxojEvmaj4o57yvRDolqMDdma9eJixoYLEEE5cR/QMNqVf3/kuIAvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TPg4A8i3F+ZZgikuxq+SMrdPpj5Q11s0Qj4ZfG2nJow=;
	b=qjysvpUfLLb38vewUrjWBj7buSugbwOqQA8lzJ1i8XJx+rThTCiqYgcOmb0v/pPq5XQI
	 eT3yzKgs3BCiZTH9oDzwsiF7MjLmT17azAXC1uOOYRfLouQhAX48aelnR0eBG6ZoUeyqw
	 qBI1KcI7M0sxcLa3+eulhgKYibqErIwSgmdih0c0P+Ujm66fltTksTSAYYCXcCqYheBNV
	 qxateIz+0zVRHTeNdkFc+vhKnmYwt39hVPM1TkCwzDI6AT0cTdLjStf6VK9hWjmxVuk45
	 LvEjbL4cNdSIK9DjuX3tgcgxlMTurQlf/WqaxcBluYvAI5CZH5+mj41FbsMp1yuridw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=cqAvXbTd;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D78A606A32D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:31:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D78A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=cqAvXbTd
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so179556a12.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:31:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796934661; x=1797539461; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TPg4A8i3F+ZZgikuxq+SMrdPpj5Q11s0Qj4ZfG2nJow=;
        b=cqAvXbTdMSkTpXuzZG9iB5uBvbNeCf7uIpkDmqvQwR8VJ0C8lDUpv1bKL5DdWdpvDb
         p/nnltnMHCxhLz6/4gPBycsojcyOYl6j0fa52Gz141unEHMdcooAsfxBw2ox1sGY9dwM
         9zoTxIvXf3ehXhu5+oe+3/PY+uqgD6vykBmi8ZrcpClNhxZu2Wkt7y12DYgEiYw1pfsa
         tPoSp6gIwcZU65ZZgfJR23vLtmzR1d0SB6otHMeCJWHxd9n3R3SWnJlYMOjzhZm1YN4r
         RmoQ8vyRuzyouu7zwquQvrQteNJd0kYpiPka+nI/NkEC0+NB1yE9VxFqRVsGWbdABKj9
         Bo/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934661; x=1797539461;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TPg4A8i3F+ZZgikuxq+SMrdPpj5Q11s0Qj4ZfG2nJow=;
        b=y4+UMY5Pr2MeEcgYuGOQhsis74XsYFNR7aTnJjrwZdXppDrXr+zTiYNE6yy1iKR/2O
         Mecz8WfM3jZYMIQE0ztPMBaooGW2wJepIFfdcX9+ePv9I+F14RuYWkpXgin7HVEPxoDw
         aCTLHt+s7eviPliXaVbYHLO7tRa3DhyadQEu082GmzXN8We+CJvAqtcMs9aSKlyae7RV
         w4N1HOFldoxeoZ74w6wVVn4FWqEsxtA8YUFiO80NSC9I0qLMf0BVxXyal+XqH1uFfVWJ
         R5hYnPmLI1GqcJSUICxE5aEP5dfLv0M0JZSsYq3aizSoaTu9Zq3k1QHMPH1h7h1SPW4o
         29eg==
X-Gm-Message-State: AB4q+uHxxHRDgwvGHNG6eF6/SC+CKe/3+H/XvrIUFy/DeyzXy8qVhT1a
	3VR9f1mLd7UTraao6ztj+zllHxB5wwtzKfi0zuvz/d1evBmPl3jTpITZgeJ0M3uGZv3g4pyS/lj
	uUUWdGqY=
X-Gm-Gg: AZFdTZeCwfV3Ewshr3azXIjZVsxxMzUk94fbyizXVMr88K3Tnrq/F0A8/AsaKTYL+3M
	vPRC51DcJW+NqS42zT1sz8Yz7KVs9hUoZx8GDhjkN9TUdvKOiP7iROqWZL2ym+HfWlU73wKePtt
	CEignHTNT9JF8nqIVKhgFaAe+8fFkZaL4NNHRztZ22iSTLBokzDEqGy5SDGore/3NKfskMUjwqs
	FGj6InYWnu79zuMt6U/g7vVE/52F06tK1P3vs4J49zq46mvkiVNjuATn8IO6/tE/clc0apcwW4s
	q9V7LRNc8gcONJEF5N2Vp1rZ3j5WiGL/c9QnYqxNADX/vHUnikVpiHy+dA/fxZNTp+Q1uUsqpY0
	y2WKdJBXDQ1MGwXjbKuxPEKvDI/N6eJbjW0X5KcBNWABKZHeHr/2DcW+I+Q6t9PiUy9RX3JWoVO
	YRtu2m2NSyiTjnqD59/oKV5U5OUtHxRpbJVwGUMgEO3JwmMZ1X6HX1dm9+W4xjHIUgso4Mwsx4Z
	aJ3Tuygz4NvsijaxDDY/subOtLNMdiHD5+HfRyRflObavQQ21vuK1ZaduHXhAkvX9U0z8Mu6w+T
	i0IWlmpxPDmn84bLordQwIMXIFIr8mWenKfKcghxsi/vwGU=
X-Received: by 2002:a05:6402:3258:20b0:6bc:d91e:19fc with SMTP id 4fb4d7f45d1cf-6c16c8b59f2mr271465a12.7.1796934661342;
        Thu, 10 Dec 2026 12:31:01 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:2])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5591sm155984a12.2.2026.12.10.12.30.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 12:31:00 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Simon Horman <horms@kernel.org>,
	David Keogh <dkeogh@amazon.com>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Woodhouse <dwmw2@infradead.org>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Nimrod Oren <noren@nvidia.com>,
	Alasdair McWilliam <alasdair@mcwilliam.dev>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Alexei Starovoitov <ast@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Shuah Khan <shuah@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Breno Leitao <leitao@debian.org>,
	=?UTF-8?q?Asbj=C3=B8rn=20Sloth=20T=C3=B8nnesen?= <ast@fiberby.net>,
	Danielle Ratson <danieller@nvidia.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kernel-team@cloudflare.com,
	nh-open-source@amazon.com,
	Stephen Hemminger <stephen@networkplumber.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	"Remy D. Farley" <one-d-wide@protonmail.com>,
	Amery Hung <ameryhung@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Roulin <aroulin@nvidia.com>,
	Anil Kaushik <anilkaushikwireless@gmail.com>,
	Demos Ra <demosthenes.ra@gmail.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Joe Damato <joe@dama.to>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Li RongQing <lirongqing@baidu.com>,
	Louis Scalbert <louis.scalbert@6wind.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Martin Karsten <mkarsten@uwaterloo.ca>,
	Matt Bobrowski <mattbobrowski@google.com>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Song Liu <song@kernel.org>,
	Thorsten Leemhuis <linux@leemhuis.info>,
	Wang Zhan <wang.zhan@smartx.com>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zhou Qiuyue <n0ps1edzz@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Jeff Layton <jlayton@kernel.org>,
	Tianyi Gao <tianyi.gao@linux.dev>,
	Tianyi Gao <tianyi@cloudflare.com>
Subject: [PATCH net-next v4 09/13] selftests: net: tx_extra_headroom: test a push at TC egress
Date: Thu, 10 Dec 2026 20:30:12 +0000
Message-ID: <dd3737a673e88a8fa0a6bb6aa48193825165d36e.1796916434.git.tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796916434.git.tianyi@cloudflare.com>
References: <cover.1796916434.git.tianyi@cloudflare.com>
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

Add test cases for the "tx_extra_headroom:<bytes>" decl tag on tcx
egress programs.

The new programs in tx_extra_headroom.bpf.c push 20 or 102 bytes after
the MAC header with bpf_skb_adjust_room() and record whether skb->head
changed. A new skb->head means that pskb_expand_head() reallocated the
packet. The record program of the test runs first and records
tx_extra_headroom. The cases check that:

- a push without a tag reallocates and a push with a tag of 20 does not;
- tx_extra_headroom is 20 with the tagged program and 0 after it is
  detached;
- with XDP on the peer, tx_extra_headroom is 20 and xdp_headroom is
  256, and at least 256 bytes are left after the push;
- with tags of 20 and 102, tx_extra_headroom is 124, the sum rounded up
  to 4 bytes, and neither push reallocates;
- with tags of 512 and 20, tx_extra_headroom is 512 and not 532, and
  XDP on the peer adds nothing above the limit.

The previous patch tests the tags that the verifier rejects.

Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
The push program follows
tools/testing/selftests/bpf/progs/test_dst_clear.c.

Replacing a program with BPF_F_REPLACE or BPF_LINK_UPDATE is not
tested, because bpftool cannot do either.

v4:
- Check xdp_headroom separately from tx_extra_headroom. Expect the sum
  of the tags rounded up to 4 bytes. Check the limit with two tags, and
  that XDP on the peer adds nothing above it.
- Use __tx_extra_headroom().

v2:
- Built from v1 5/8. Attach with tcx and declare the headroom with
  a decl tag, instead of a tc filter and IFLA_TX_EXTRA_HEADROOM.
- Add the detach, peer XDP, two program and maximum cases.
---
 .../selftests/net/tx_extra_headroom.bpf.c     |  58 +++++++++-
 .../selftests/net/tx_extra_headroom.py        | 100 +++++++++++++++++-
 2 files changed, 155 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/tx_extra_headroom.bpf.c b/tools/testing/selftests/net/tx_extra_headroom.bpf.c
index b988f9300d9b..d04f4fad7de8 100644
--- a/tools/testing/selftests/net/tx_extra_headroom.bpf.c
+++ b/tools/testing/selftests/net/tx_extra_headroom.bpf.c
@@ -1,5 +1,4 @@
 // SPDX-License-Identifier: GPL-2.0
-/* Record the headroom fields of a test packet. */
 #include <stdbool.h>
 #include <linux/bpf.h>
 #include <linux/if_ether.h>
@@ -12,6 +11,9 @@
 #include <bpf/bpf_helpers.h>
 
 #define UDP_TEST_PORT 9999
+#define PUSH_LEN 20
+#define PUSH_LONG_LEN 102
+#define PUSH_MARK 0x1d
 
 struct net_device {
 	unsigned short needed_headroom;
@@ -34,6 +36,8 @@ __u32 tx_extra_headroom;
 __u32 xdp_headroom;
 bool pp_recycle;
 __u32 headroom;
+__u32 pushes;
+bool reallocated;
 
 static bool is_test_packet(struct __sk_buff *skb)
 {
@@ -86,4 +90,56 @@ int record(struct __sk_buff *skb)
 	return TCX_NEXT;
 }
 
+static int push(struct __sk_buff *skb, int len)
+{
+	struct sk_buff *kskb;
+	unsigned char *head;
+	int ret;
+
+	if (skb->mark != PUSH_MARK && !is_test_packet(skb))
+		return TCX_NEXT;
+
+	kskb = bpf_cast_to_kern_ctx(skb);
+	headroom = kskb->data - kskb->head;
+
+	/* pskb_expand_head() always allocates a new skb->head. */
+	head = kskb->head;
+	ret = bpf_skb_adjust_room(skb, len, BPF_ADJ_ROOM_MAC, 0);
+	if (kskb->head != head)
+		reallocated = true;
+	if (!ret)
+		pushes++;
+
+	/* The next program cannot parse the packet after the push. */
+	skb->mark = PUSH_MARK;
+	return TCX_NEXT;
+}
+
+SEC("tcx/egress")
+int push_untagged(struct __sk_buff *skb)
+{
+	return push(skb, PUSH_LEN);
+}
+
+SEC("tcx/egress")
+__tx_extra_headroom(20)
+int push_tagged(struct __sk_buff *skb)
+{
+	return push(skb, PUSH_LEN);
+}
+
+SEC("tcx/egress")
+__tx_extra_headroom(102)
+int push_tagged_long(struct __sk_buff *skb)
+{
+	return push(skb, PUSH_LONG_LEN);
+}
+
+SEC("tcx/egress")
+__tx_extra_headroom(512)
+int tag_max(struct __sk_buff *skb)
+{
+	return TCX_NEXT;
+}
+
 char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/net/tx_extra_headroom.py b/tools/testing/selftests/net/tx_extra_headroom.py
index b8e7304bf933..3974cea5ee6f 100755
--- a/tools/testing/selftests/net/tx_extra_headroom.py
+++ b/tools/testing/selftests/net/tx_extra_headroom.py
@@ -7,7 +7,7 @@ import socket
 import struct
 from pathlib import Path
 
-from lib.py import ksft_run, ksft_exit, ksft_eq, ksft_gt
+from lib.py import ksft_run, ksft_exit, ksft_eq, ksft_ge, ksft_gt
 from lib.py import KsftSkipEx, KsftFailEx
 from lib.py import ksft_busy_wait, ksft_variants, KsftNamedVariant
 from lib.py import cmd, defer, ip, bpftool, bpf_prog_map_ids
@@ -18,8 +18,11 @@ XDP_OBJ = Path(__file__).parent / "lib/xdp_dummy.bpf.o"
 XDP_HELPER = Path(__file__).parent / "lib/xdp_helper"
 PIN_DIR = Path("/sys/fs/bpf/tx_extra_headroom")
 PORT = 9999  # UDP_TEST_PORT in tx_extra_headroom.bpf.c
+PUSH_LEN = 20  # PUSH_LEN in tx_extra_headroom.bpf.c
+PUSH_LONG_LEN = 102  # PUSH_LONG_LEN in tx_extra_headroom.bpf.c
 ETH_P_ALL = 0x0003
 XDP_PACKET_HEADROOM = 256
+TX_EXTRA_HEADROOM_MAX = 512  # NETDEV_TX_EXTRA_HEADROOM_MAX
 
 
 def _setup_addrs(peer_ns, dev, peer):
@@ -270,6 +273,94 @@ def test_bridge_vxlan() -> None:
     ksft_eq(bss["headroom"], headroom)
 
 
+@ksft_variants([
+    KsftNamedVariant("untagged", "push_untagged", 0, True),
+    KsftNamedVariant("tagged", "push_tagged", PUSH_LEN, False),
+])
+def test_push(prog, tx_extra_headroom, reallocated) -> None:
+    """Check that the tag of a tcx program avoids a reallocation."""
+    with NetNS() as send_ns, NetNS() as peer_ns, NetNSEnter(str(send_ns)):
+        _setup_veth(peer_ns)
+        map_id = _load_progs()
+        _attach_tcx("veth0", "egress", "record")
+        _attach_tcx("veth0", "egress", prog)
+        _send_udp4()
+        bss = _read_bss(map_id)
+
+    ksft_eq(bss["pushes"], 1)
+    ksft_eq(bss["tx_extra_headroom"], tx_extra_headroom)
+    ksft_eq(bss["reallocated"], reallocated)
+
+
+def test_push_detach() -> None:
+    """Check that detaching the tagged program clears tx_extra_headroom."""
+    with NetNS() as send_ns, NetNS() as peer_ns, NetNSEnter(str(send_ns)):
+        _setup_veth(peer_ns)
+        map_id = _load_progs()
+        _attach_tcx("veth0", "egress", "record")
+        _attach_tcx("veth0", "egress", "push_tagged")
+        _send_udp4()
+        ksft_eq(_read_bss(map_id)["tx_extra_headroom"], PUSH_LEN)
+        # Without a program argument, bpftool detaches the last program.
+        bpftool("net detach tcx_egress dev veth0")
+        _send_udp4()
+        ksft_eq(_read_bss(map_id)["tx_extra_headroom"], 0)
+
+
+def test_push_peer_xdp() -> None:
+    """Check that the tag and XDP on the peer add up."""
+    with NetNS() as send_ns, NetNS() as peer_ns, NetNSEnter(str(send_ns)):
+        _setup_veth(peer_ns)
+        map_id = _load_progs()
+        _attach_tcx("veth0", "egress", "record")
+        _attach_tcx("veth0", "egress", "push_tagged")
+        _attach_xdp(peer_ns)
+        _send_udp4()
+        bss = _read_bss(map_id)
+
+    ksft_eq(bss["pushes"], 1)
+    ksft_eq(bss["tx_extra_headroom"], PUSH_LEN)
+    ksft_eq(bss["xdp_headroom"], XDP_PACKET_HEADROOM)
+    ksft_ge(bss["headroom"] - PUSH_LEN, XDP_PACKET_HEADROOM,
+            "headroom left for XDP after the push")
+
+
+def test_push_two_progs() -> None:
+    """Check that the tags of two tcx programs add up, rounded up to 4."""
+    with NetNS() as send_ns, NetNS() as peer_ns, NetNSEnter(str(send_ns)):
+        _setup_veth(peer_ns)
+        map_id = _load_progs()
+        _attach_tcx("veth0", "egress", "record")
+        _attach_tcx("veth0", "egress", "push_tagged")
+        _attach_tcx("veth0", "egress", "push_tagged_long")
+        _send_udp4()
+        bss = _read_bss(map_id)
+
+    ksft_eq(bss["pushes"], 2)
+    ksft_eq(bss["tx_extra_headroom"], (PUSH_LEN + PUSH_LONG_LEN + 3) // 4 * 4)
+    ksft_eq(bss["reallocated"], False, "a push reallocated the head")
+
+
+def test_tag_max() -> None:
+    """Check that the maximum tag is accepted and that the sum is limited."""
+    with NetNS() as send_ns, NetNS() as peer_ns, NetNSEnter(str(send_ns)):
+        _setup_veth(peer_ns)
+        map_id = _load_progs()
+        _attach_tcx("veth0", "egress", "record")
+        _attach_tcx("veth0", "egress", "tag_max")
+        _attach_tcx("veth0", "egress", "push_tagged")
+        _send_udp4()
+        bss = _read_bss(map_id)
+        _attach_xdp(peer_ns)
+        _send_udp4()
+        bss_xdp = _read_bss(map_id)
+
+    ksft_eq(bss["tx_extra_headroom"], TX_EXTRA_HEADROOM_MAX)
+    ksft_eq(bss_xdp["xdp_headroom"], XDP_PACKET_HEADROOM)
+    # The limit also covers the headroom for XDP on the peer.
+    ksft_eq(bss_xdp["headroom"], bss["headroom"])
+
+
 def main() -> None:
     """Run all test cases."""
     if "/sys/fs/bpf type bpf" not in cmd("mount").stdout:
@@ -279,7 +370,12 @@ def main() -> None:
               test_peer_xdp_netkit,
               test_detach,
               test_bond,
-              test_bridge_vxlan])
+              test_bridge_vxlan,
+              test_push,
+              test_push_detach,
+              test_push_peer_xdp,
+              test_push_two_progs,
+              test_tag_max])
     ksft_exit()
 
 
-- 
2.56.0

