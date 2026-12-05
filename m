Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796437341;
	b=BMfpXeHUoVvmaPsJnE0X7z+YcxH22XXIXEOCv0T4j6+05d4y9fTyj9I/VSMOfp+RsQom
	 2LRf78t61cZ5+8At63uyj0RZ2X8u3o3PXsxi7ycFZBQBbrEZfcElpyiQ7gJmdmusbTpHZ
	 5Axlvfrb09ONrY9NESmFA4wtsFvTEDWeYQd3kVQW95JMnP/MYbTZ07Xd25oCNXGrkizpj
	 uuAyFy16J47u4HXsB+PjbNTC2nBLjq1DKuqtyZfvLljwQ5IACCi81zz+OpJJZQsBRmmUh
	 kNBKLOT6v0Gzuv8slcAd5DclQeBrIdIGPZ2gsU0lv+ozKs2uA8+ZiUVS6AjBer/Phow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796437341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pVAuKlzdLnEcqWbwsxmA9oyHb6ektU5tI3ZcbFgTsGY=;
	b=G8Wjjgcf+IAouunK4/i6Ean+f+/ILdZHZ/iYQLrcorkt+M0ASXLXCjKuojFzKm1CSGw+
	 FNrLzg7cI0Pxlsqya7/T0vPe/86q2yoC+H97zvIXzB86NhCXCno3UN6DTqobuNWkHN2Pa
	 e9b6MZDzZN+rTRVhs56U7WIsZuH/XsH6FpKcvU+nge8DL7IZ/cVSydm9Zf3RyX4Ed1O91
	 v0MlwRhxE3WnFg/klzkUb0M4sa5EFoo8iplaIn9yaqcfccycOXCGLCbALcE6byfQZSHL7
	 5+ob6LHf5B4uZXa5h5wD7ubz+dihNQvwKPC88G9D4zkare6h+Ownk3geFtAs9gVxp2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PgtdOLgZ;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80298606A322
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 02:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80298606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PgtdOLgZ
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso1813464eec.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 18:22:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796437341; x=1797042141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pVAuKlzdLnEcqWbwsxmA9oyHb6ektU5tI3ZcbFgTsGY=;
        b=PgtdOLgZE/BE8KWrNhOHsXXb0pA82Zhpd9aJRNWZw4PbiV4nXeq0b1w1FcWr+9UblT
         IsbpiLX9MvfzeLXpK1lfvQaV0Va57+bJiYxQjcGkJkkKzFIG0SCd4rv8jV9mGwRFf7e0
         LqTH70NT4cpBazXyHi1tTPzsXD7dzwcemuT58kQPCPZNaOARYo8y89hB3rFzkWfsxVJl
         /k6gVP7y4x+OzeMS5khRSCCAGa2hT7GEq07locHrVJ2LUF7sSOCY/DwSoRvkA18LSZy/
         5XzzVe8TCKpzXBnCV7qo1krX3YY0Hr2nNVtvDBgi+1m7HnKB8qA0ZNgQkR9QY/aiIyw1
         uwrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796437341; x=1797042141;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pVAuKlzdLnEcqWbwsxmA9oyHb6ektU5tI3ZcbFgTsGY=;
        b=Bj3XfhNtzpVml8sT8CEDapR2uS0zjihdteRe6WhvniS3s15RM/pLLJz4R+3Qe9Rz2n
         qf/NVXJKV0YCpyclAtazhJncXI6l/QM5fXyvSLIEon+5+F56W8cOjOr9sq0S2qgb96Dz
         PPN+ai+qr4HtNPbvwHfRGe/SAIFismQ2ylMpdKpLyDS644ffs6T3gVmULgdGjZxYjeQ+
         cVI17fmEC+xMoenb4Y0GasrXF48ij73+f14FsI9gJbSNY4ge25chWjjG2OxSReSpxPge
         8BI/QZ3aZZAAS8vYERXguq938JwKuttSySTNUd25hsl7/5BRNANnughMXbGpASzxd+el
         AJag==
X-Forwarded-Encrypted: i=1; AL+hErHA84HtevZma0nx0V/yJstx4wACvjh6jMKfHrlTXHGnJHztkCKzwJlw8PCUSrkRmfu6CGPCp70=@vger.kernel.org
X-Gm-Message-State: APuU4Z8sE2EnzWRq0aXSw1wgyjidEIH5O7zSUP9vmNWDU0eI2F1crgah
	JnvysPetWUjpkntMjJ28kstIHkngG+mhV8qXHyPhaHrrMOiW0992fOlX
X-Gm-Gg: AZFdTZcFUdhDdthj+7aUhDPtexr3us0TN+8DDHmHTudaIV8a0W+RImp1RuwlcLFo4d7
	y2W5+Ew01bgS0UwNTreSrGKl51OuLHtKxhPzyXW/RF9SKplTia2jU9yVcDjMs9gVWabFGBEg+ug
	hVSiik+wvtXcJrYbMRLFTnNTxYKASdG9nht30F2Jm6eBXI6V4THBjnqEEcDpJxN+CxmLblgFnkP
	rA4aOB1bY10ctoPHR/VAl+Ul9KTNVZkhZDYrlmXtU3YB+mjhUetvJ/3B0s3kXgst9tnkN6jVaLB
	aXUZ9zBLzPX5ZNbC4ObnMkkhKZmlo528JHGHcD5w7qligZiKqKRWloP0dKdYGBv9H0DL+gTwBwD
	dZVC4LA4e7p8iAF5PXr+Aa8lEjIKzpV+yrY/6fiKcbnZMNAzTJI7S4T7H00WxyCwpCeFe0xt/6k
	A2hDbKWkFGfT5EqM5SDXBM/vX8ACXx62FUTjeQGHVcnS7WSdYxKWs6nWc2Lgr7j0+9VZR3wiP30
	Md+hRaK/fUXzgVhKi7VQtZ+reSJb1K97KInZ9ZT3lhNoNQ23HivOE7TZtu0Q8wIfOAAQWXtweNX
	k0uPActeyz/JzYy1wmUFXW1B7Ma30S8HsUOtLrRi6FF87RL6tsQ0KHm2fziZ1Oe5jH53GSbosKB
	X06uCbLJx7aq1s/PmqMG6aAItIhu1P5l/QqWEVQzqpvRDQzJur5GDKTutl4aA2Q==
X-Received: by 2002:a05:7301:4603:b0:386:b3aa:77f0 with SMTP id 5a478bee46e88-38752130035mr3441134eec.18.1796437340505;
        Fri, 04 Dec 2026 18:22:20 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm12831917eec.26.2026.12.04.18.22.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 18:22:20 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	davem@davemloft.net,
	willemb@google.com
Cc: horms@kernel.org,
	shuah@kernel.org,
	0x7f454c46@gmail.com,
	dsahern@kernel.org,
	rastislav.szabo@isovalent.com,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH net-next] selftests: net: tcp_ao: test listen socket RST to a v4-mapped peer
Date: Sat,  5 Dec 2026 02:22:10 +0000
Message-ID: <20261205022210.49972-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Test that a dual-stack listen socket replies with a signed RST to an
IPv4 segment from a peer whose key was added with a v4-mapped address.

Commit ef3e21c61baa ("net/tcp-ao: fix reset key lookup for IPv4 segments
on IPv6 listeners") fixed the key lookup for this RST, and a selftest
was suggested in its review [1].

The server kills the accepted socket without sending a FIN or a RST, so
the data that the client sends next reaches the listen socket, which
replies with a RST. That RST is signed without the ISNs of the
connection and the client drops it as a bad segment, so the test checks
the OutRsts counter on the server and expects a tcp_ao_mismatch event on
the client. The case runs after the netstat checks, as those expect no
bad segments. In the _ipv4 build the listen socket is an AF_INET6 one
bound to :: and the key is added for the v4-mapped address of the
client.

Let __test_listen_socket() take the family from the address, and let
test_cmp_getsockopt_setsockopt() compare a v4-mapped key address with
the AF_INET address that getsockopt() returns for it.

Without the fix, rst_ipv4 fails:

  not ok 15 listen RST: OutRsts counter did not increase: 3 <= 3
  not ok 16 Some trace events were expected, but didn't occur

Link: https://lore.kernel.org/all/CAL4WiiovxhEi8G4W9F7faF9COPTaUcjo_1VF2ObJpbUB0i1ibw@mail.gmail.com/ [1]
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 tools/testing/selftests/net/tcp_ao/lib/sock.c | 13 ++-
 tools/testing/selftests/net/tcp_ao/rst.c      | 99 ++++++++++++++++++-
 2 files changed, 109 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/tcp_ao/lib/sock.c b/tools/testing/selftests/net/tcp_ao/lib/sock.c
index 2e7b06a1a156..7121275cce3b 100644
--- a/tools/testing/selftests/net/tcp_ao/lib/sock.c
+++ b/tools/testing/selftests/net/tcp_ao/lib/sock.c
@@ -10,7 +10,8 @@
 const unsigned int test_server_port = 7010;
 int __test_listen_socket(int backlog, void *addr, size_t addr_sz)
 {
-	int err, sk = socket(test_family, SOCK_STREAM, IPPROTO_TCP);
+	int err, sk = socket(((struct sockaddr *)addr)->sa_family,
+			     SOCK_STREAM, IPPROTO_TCP);
 	long flags;
 
 	if (sk < 0)
@@ -302,6 +303,8 @@ int test_set_ao_info(int sk, struct tcp_ao_info_opt *in)
 int test_cmp_getsockopt_setsockopt(const struct tcp_ao_add *a,
 				   const struct tcp_ao_getsockopt *b)
 {
+	const struct sockaddr_in6 *a6 = (void *)&a->addr;
+	const struct sockaddr_in *b4 = (void *)&b->addr;
 	bool is_kdf_aes_128_cmac = false;
 	bool is_cmac_aes = false;
 
@@ -343,7 +346,13 @@ do {									\
 				b->key, a->key);
 		return -1;
 	}
-	if (memcmp(&b->addr, &a->addr, sizeof(b->addr))) {
+	if (a6->sin6_family == AF_INET6 && IN6_IS_ADDR_V4MAPPED(&a6->sin6_addr)) {
+		if (b4->sin_family != AF_INET ||
+		    b4->sin_addr.s_addr != a6->sin6_addr.s6_addr32[3]) {
+			test_fail("getsockopt(): returned address is different");
+			return -1;
+		}
+	} else if (memcmp(&b->addr, &a->addr, sizeof(b->addr))) {
 		test_fail("getsockopt(): returned address is different");
 		return -1;
 	}
diff --git a/tools/testing/selftests/net/tcp_ao/rst.c b/tools/testing/selftests/net/tcp_ao/rst.c
index 883cddf377cf..ce9d24ac6437 100644
--- a/tools/testing/selftests/net/tcp_ao/rst.c
+++ b/tools/testing/selftests/net/tcp_ao/rst.c
@@ -170,6 +170,74 @@ static void test_server_passive_rst(unsigned int port)
 	synchronize_threads(); /* 6: server exits */
 }
 
+#ifndef IPV6_TEST
+static int test_listen_socket_v4mapped(unsigned int port)
+{
+	struct sockaddr_in6 addr = {
+		.sin6_family	= AF_INET6,
+		.sin6_port	= htons(port),
+	};
+	struct tcp_ao_add ao;
+	int sk;
+
+	sk = __test_listen_socket(1, &addr, sizeof(addr));
+
+	addr.sin6_port = 0;
+	addr.sin6_addr.s6_addr32[2] = htonl(0xffff);
+	addr.sin6_addr.s6_addr32[3] = this_ip_dest.a4.s_addr;
+
+	if (test_prepare_key_sockaddr(&ao, DEFAULT_TEST_ALGO, &addr, sizeof(addr),
+				      false, false, DEFAULT_TEST_PREFIX, 0, 100, 100,
+				      0, 0, strlen(DEFAULT_TEST_PASSWORD),
+				      DEFAULT_TEST_PASSWORD))
+		test_error("test_prepare_key_sockaddr()");
+	if (setsockopt(sk, IPPROTO_TCP, TCP_AO_ADD_KEY, &ao, sizeof(ao)))
+		test_error("setsockopt(TCP_AO_ADD_KEY)");
+	if (test_verify_socket_key(sk, &ao))
+		test_error("test_verify_socket_key()");
+
+	return sk;
+}
+#endif
+
+static void test_server_listen_rst(unsigned int port)
+{
+	uint64_t before_cnt, after_cnt;
+	int sk, lsk;
+
+#ifdef IPV6_TEST
+	lsk = test_listen_socket(this_ip_addr, port, 1);
+	if (test_add_key(lsk, DEFAULT_TEST_PASSWORD, this_ip_dest, -1, 100, 100))
+		test_error("setsockopt(TCP_AO_ADD_KEY)");
+#else
+	lsk = test_listen_socket_v4mapped(port);
+#endif
+
+	synchronize_threads(); /* 1: MKT added => connect() */
+	if (test_wait_fd(lsk, TEST_TIMEOUT_SEC, 0))
+		test_error("test_wait_fd()");
+
+	sk = accept(lsk, NULL, NULL);
+	if (sk < 0)
+		test_error("accept()");
+
+	test_kill_sk(sk);
+	before_cnt = netstat_get_one("OutRsts", NULL);
+
+	synchronize_threads(); /* 2: accepted socket killed => send data */
+	synchronize_threads(); /* 3: client counters read => data sent */
+	synchronize_threads(); /* 4: client waited for the RST */
+	after_cnt = netstat_get_one("OutRsts", NULL);
+	if (after_cnt <= before_cnt)
+		test_fail("listen RST: OutRsts counter did not increase: %" PRIu64 " <= %" PRIu64,
+			  after_cnt, before_cnt);
+	else
+		test_ok("listen RST: counter OutRsts increased %" PRIu64 " => %" PRIu64,
+			before_cnt, after_cnt);
+
+	close(lsk);
+}
+
 static void *server_fn(void *arg)
 {
 	struct netstat *ns_before, *ns_after;
@@ -184,6 +252,8 @@ static void *server_fn(void *arg)
 	netstats_check(ns_before, ns_after, "server");
 	netstat_free(ns_after);
 	netstat_free(ns_before);
+
+	test_server_listen_rst(port++);
 	synchronize_threads(); /* exit */
 
 	synchronize_threads(); /* don't race to exit() - client exits */
@@ -433,6 +503,32 @@ static void test_client_passive_rst(unsigned int port)
 	test_assert_counters("client passive RST", &cnt1, &cnt2, TEST_CNT_GOOD);
 }
 
+static void test_client_listen_rst(unsigned int port)
+{
+	int sk, dummy;
+
+	sk = socket(test_family, SOCK_STREAM, IPPROTO_TCP);
+	if (sk < 0)
+		test_error("socket()");
+
+	if (test_add_key(sk, DEFAULT_TEST_PASSWORD, this_ip_dest, -1, 100, 100))
+		test_error("setsockopt(TCP_AO_ADD_KEY)");
+
+	synchronize_threads(); /* 1: MKT added => connect() */
+	if (test_connect_socket(sk, this_ip_dest, port) <= 0)
+		test_error("failed to connect()");
+
+	trace_ao_event_expect(TCP_AO_MISMATCH, this_ip_dest, this_ip_addr,
+			      port, -1, 0, 0, 0, 1, 0, 0, 100, 100, -1);
+
+	synchronize_threads(); /* 2: accepted socket killed => send data */
+	if (!test_skpair_client(sk, packet_sz, 1, TEST_CNT_BAD, &dummy))
+		test_fail("listen RST: client sock is yet connected");
+
+	synchronize_threads(); /* 4: client waited for the RST */
+	test_kill_sk(sk);
+}
+
 static void *client_fn(void *arg)
 {
 	struct netstat *ns_before, *ns_after;
@@ -448,12 +544,13 @@ static void *client_fn(void *arg)
 	netstat_free(ns_after);
 	netstat_free(ns_before);
 
+	test_client_listen_rst(port++);
 	synchronize_threads(); /* exit */
 	return NULL;
 }
 
 int main(int argc, char *argv[])
 {
-	test_init(15, server_fn, client_fn);
+	test_init(16, server_fn, client_fn);
 	return 0;
 }
-- 
2.43.0

