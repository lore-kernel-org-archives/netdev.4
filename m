Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619545;
	b=dJYJ4x8hh54NVsIuqvRDT4vCLK2qc/EP4WZ93Yi4zPzaFTsrBJGrFnHQScsOCR7Zr4X3
	 UgQZ9mOeWXrexHz98GoInHr7HwI5ppZ/QW11Qh82ZMc2ddp2abLNvlsi/J4Li9SmsVEPT
	 KNDotfn2oSNMxjTcXKqjF+8YINENQm6PFuA4QP6WIRPVt5MzwVFwMvBq/fV43J1Tav6Pe
	 znh68gH2KmABFlJpU3ux8KNMqazaNdYM4kD1xBgRecvEzTqcwmCIEm9YkzBMKsoOsu+k/
	 OhTC7WALKkUANa7olnFPmB414ssjXOoJEogbewKVl+siF1iKNJaA38H0VduTtFjWrHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UR0hmNivOsAEhVO9AxP0ks7LRzs3N05er9W2CQmdwig=;
	b=HAsSqVY49bTcmMMtXwjSVnCyZe1fMcu1JFwAcfciEaWO9lNZtEbHbq0bT0OQeUdoNeiR
	 GAMMwvYYBHyYDbZer83JaBXjbD93fpId3TkUSkf7Jkl1i7viVFeL1Irb6LG211skvcF7i
	 WCef62cwcm0hGUOzDcaWP7OVdxy5zSkzB2CiFDofTsvaDGJkmUiknGbc/j8EsaQCHHi9c
	 RHkXu8B4RA42m6zMA4vqZUCQ8Algt0b1cMwd9+XCust6v+upMxIhVYkq1yJQJ/R/avy/n
	 Cfi/00dRM8KrO4oi8CpPmF5IGtRhB5/dtdjmy1U45HHwYbifFT0oYZqawQkBmubL8AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="j/1Lp9Zk";
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D01606A336
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93D01606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=j/1Lp9Zk
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55e785b41fso332570966b.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797619543; x=1798224343; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UR0hmNivOsAEhVO9AxP0ks7LRzs3N05er9W2CQmdwig=;
        b=j/1Lp9Zk6gJkXBHPoaY2tQnchqzcQrzgRaoN9pGBsXNvoObuhXmh5bG+ilgHSa33J/
         fYI0q0xpWov5IMIkLCvRR5CTK8Fn3ak4QnEyOz00SXSsc4x8JntLhio/ZY4q3CXljmTC
         AfEpO9y5gsdwT7vZtN/QztTzQhWafUwgZV27EyHSc7HxYzrWC0heUCSxbM8BsK9tAead
         O3qOrIM3rBGq7AcmuMkQRBgHKdpy3cmMywi79NwIXTwlCX5YdFxThsj/TM/f8XTDBIT/
         37gInmdZpnW13xYMeM0woJ/FgrFxTqVpEnSGjx7Oi1PDjt8XF3fZBNPyxk3x/Sol9fHa
         ZdhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797619543; x=1798224343;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UR0hmNivOsAEhVO9AxP0ks7LRzs3N05er9W2CQmdwig=;
        b=GaExSKCv64YYcYbSO+hApbJxrPf6eOt7PWxgULZFuu0HXRHIylqqqvJxFX7B5Tbyrc
         A7aj8gvv+hNXr/o+j0K/E+TPEPGT+OBRfvS8QcF91mGZDYfkxuqOBiS/frx0SVw+01cO
         Q6K+ui10a3ZOYQG27m2pq6BKcFeTmfJNeGhjnB+X1vdC9ZfZYP4p9IeTddGr3APIqGZS
         1Aty5rT4lH/9QmJDQAPNtuEb1JCuFaiTjnBBHTxJQ1LcuKL1bvu+BsXOBQwVWYCnNtEu
         vB3LsqkIGCkr84goDb/aZztulQUzuJSvKiinlnEsB77xM1h2cnIYTGt42yTWMR/WBvJi
         onKA==
X-Forwarded-Encrypted: i=1; AL+hErGwvVTzIPbJfdIrHuEQxz/opH+8UdoIuo0/Z1H0jtLvLTM3fLymFUawqOe/hxZBpbdrZPyVsJY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHhp3nVRpoqtcTliOyTBsIdbMfHkVFckNJERDoBbUD6GBYX3lE
	ur3tn6L38FdM9Qi/vzaNRKoqla0BcNLHz/IFmw7/McXkk0+giFRTbdOgcdzDKxkaXg==
X-Gm-Gg: AZFdTZfiJvedkV5xNlIvHkoo7JvgmO7+6ARlHigKuxwEpkWzAxsmcS4DktZUO9f3AMl
	bqFw7WSAoIzTYnWYspJVWyX6ZkqokRfVXj4mRdspaR/JSlrRN4ZtadyztcrsyObq26wD4v4kJVq
	HVU7M5nPaAGS3mNa3UKc6B2KWBNUWHjttjgbJB38WwghPnrYAvUz/GVQ3zmbP1Wn/tGbBT8t5ZP
	9rSAM00AkVcyOhmK1InJAqw1tCOkBieELpn+6uX1MXama+aKWhzWSUx/F8vYSMX1wZWShoJlTa0
	Jq7UjqZDxHXc+Z87EBtXYTzTjA3VyqPEcDmWElLqLFT601dS0xpPnCT/l9o7eW9gmbK3H+rMvMo
	JLnalFGa8aNcaTGA/+2FTbUNRauP2riVF2H0IV1JW4UM72btkiVKMYY09oAxd1A8EifO4k3Jgnp
	F41K/Ub9hVJD5W+g49q3MVGtW1FLS8WccaA5coISMlEjMnRNUXMwFrNj7MaMpLEsV9iGMdvzoCP
	1YBrjC4msKLv4tFeql+MjuDxWNvxRuPLzbqp13K5kNpnftDbzn5gEXJnaelP5y4+S/tjY8+1oum
	VIqHcX/Cxy0TDKBKrMSOxbqejvPU4ZGnFeAL+o3f0ceRso50APjCMHY5Wcy3hvVUDVIW+GUPOIx
	jOuzl5u33R2K0vUrwF4WwJFHnGG+jdLR57V/5VYK+gb9oGbf3jnQBflh0CZOXuZAZWwR/eSsYHy
	EvAtzQCwwmlctXHFZy7Q8wZQ3pFKX9c1v2tW0o8qIB6sXQmhESVMuqAHJBY6vajTqbuVc+ax+8y
	fC9FD0jmWyi6WxE3X/8/5+O9YkGC0mlljRvpTcq1UistfhBPnQo841RJh8bp6SFRov1p6W5DiO6
	FHLUTJfN3ypADc2uWu0aHN/J4cHYly7Sm7KkbRA1dzIo9NG7G3L58JdZ
X-Received: by 2002:a17:907:9482:b0:c50:4b6e:329 with SMTP id a640c23a62f3a-c56a35a1f9amr503795566b.15.1797619542924;
        Fri, 18 Dec 2026 10:45:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599117b734sm15305866b.34.2026.12.18.10.45.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:45:42 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: bpf@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	shuah@kernel.org,
	posk@google.com,
	dsahern@gmail.com,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next 3/3] selftests/bpf: lwt_ip_encap: cover IPIP and a forwarded tunnel packet
Date: Fri, 18 Dec 2026 19:45:31 +0100
Message-ID: <20261218184532.1340667-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218184532.1340667-1-julius@bairaktaris.de>
References: <20261218184532.1340667-1-julius@bairaktaris.de>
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

Add an encap_ipip program that pushes an IPv4 header with protocol
IPPROTO_IPIP, or IPPROTO_IPV6 for an IPv6 packet, and run the
lwt_ip_encap egress and ingress cases with it; IPIP and SIT devices in
NS3 end the tunnel. The egress case sends TCP GSO packets through the
program, which bpf_lwt_push_encap() refused before "bpf: lwt: accept
IPIP encapsulation of GSO packets".

lwt_ip_encap_tunnel forwards the TCP GSO packets of an IPIP tunnel
through an LWT xmit route in NS2 that pushes the GRE header of
encap_gre, with GRE segmentation off on the egress veth so that the
packets are segmented in software. Those are the packets that "bpf:
lwt: keep the inner transport header of an encapsulated packet" no
longer drops.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 .../selftests/bpf/prog_tests/lwt_ip_encap.c   | 102 +++++++++++++++---
 .../selftests/bpf/progs/test_lwt_ip_encap.c   |  33 ++++++
 2 files changed, 122 insertions(+), 13 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/lwt_ip_encap.c b/tools/testing/selftests/bpf/prog_tests/lwt_ip_encap.c
index 5c5560d45c5b4..88e6fee4cd204 100644
--- a/tools/testing/selftests/bpf/prog_tests/lwt_ip_encap.c
+++ b/tools/testing/selftests/bpf/prog_tests/lwt_ip_encap.c
@@ -36,6 +36,8 @@
 #define IP6_ADDR_GRE "fb10::1"
 
 #define IP4_ADDR_VXLAN  "172.16.17.100"
+#define IP4_ADDR_TUN_1 "10.20.0.1"
+#define IP4_ADDR_TUN_4 "10.20.0.4"
 #define IP6_ADDR_VXLAN  "fb11::1"
 
 #define IP6_ADDR_SRC IP6_ADDR_1
@@ -318,6 +320,16 @@ static int configure_ns3(const char *ns3)
 	SYS(fail, "ip link set gre6_dev up");
 	SYS(fail, "ip a add %s dev gre6_dev", IP6_ADDR_GRE);
 
+	/* Configure IPIP and SIT devices for the IPv4 and IPv6 packets that
+	 * encap_ipip sends to IP4_ADDR_GRE
+	 */
+	SYS(fail, "ip tunnel add ipip_dev mode ipip remote %s local %s ttl 255",
+	    IP4_ADDR_1, IP4_ADDR_GRE);
+	SYS(fail, "ip link set ipip_dev up");
+	SYS(fail, "ip tunnel add sit_dev mode sit remote %s local %s ttl 255",
+	    IP4_ADDR_1, IP4_ADDR_GRE);
+	SYS(fail, "ip link set sit_dev up");
+
 	close_netns(nstoken);
 	return 0;
 fail:
@@ -399,9 +411,9 @@ static int add_unreachable_routes_to_gredev(const char *ns1, const char *ns2, co
 #define GSO_SIZE 5000
 #define GSO_TCP_PORT 9000
 /* This tests the fix from commit ea0371f78799 ("net: fix GSO in bpf_lwt_push_ip_encap") */
-static int test_gso_fix(const char *ns1, const char *ns3, int family)
+static int test_gso_fix(const char *ns1, const char *ns3, int family,
+			const char *ip_addr)
 {
-	const char *ip_addr = family == AF_INET ? IP4_ADDR_DST : IP6_ADDR_DST;
 	char gso_packet[GSO_SIZE] = {};
 	struct nstoken *nstoken = NULL;
 	int sfd, cfd, afd;
@@ -490,12 +502,11 @@ static int check_ping_fails(const char *ns1)
 #define INGRESS false
 #define IPV4_ENCAP true
 #define IPV6_ENCAP false
-static void lwt_ip_encap(bool ipv4_encap, bool egress, const char *vrf)
+static void lwt_ip_encap(const char *sec, bool egress, const char *vrf)
 {
 	char ns1[NETNS_NAME_SIZE] = NETNS_BASE "-1-";
 	char ns2[NETNS_NAME_SIZE] = NETNS_BASE "-2-";
 	char ns3[NETNS_NAME_SIZE] = NETNS_BASE "-3-";
-	char *sec = ipv4_encap ?  "encap_gre" : "encap_gre6";
 
 	if (!vrf)
 		return;
@@ -540,7 +551,8 @@ static void lwt_ip_encap(bool ipv4_encap, bool egress, const char *vrf)
 	 * source IP/device, which is easy to do with ping but hard with TCP.
 	 */
 	if (egress && !vrf[0]) {
-		if (!ASSERT_OK(test_gso_fix(ns1, ns3, AF_INET), "test GSO"))
+		if (!ASSERT_OK(test_gso_fix(ns1, ns3, AF_INET, IP4_ADDR_DST),
+			       "test GSO"))
 			goto out;
 	}
 
@@ -565,37 +577,100 @@ static void lwt_ip_encap(bool ipv4_encap, bool egress, const char *vrf)
 void test_lwt_ip_encap_vrf_ipv6(void)
 {
 	if (test__start_subtest("egress"))
-		lwt_ip_encap(IPV6_ENCAP, EGRESS, "vrf red");
+		lwt_ip_encap("encap_gre6", EGRESS, "vrf red");
 
 	if (test__start_subtest("ingress"))
-		lwt_ip_encap(IPV6_ENCAP, INGRESS, "vrf red");
+		lwt_ip_encap("encap_gre6", INGRESS, "vrf red");
 }
 
 void test_lwt_ip_encap_vrf_ipv4(void)
 {
 	if (test__start_subtest("egress"))
-		lwt_ip_encap(IPV4_ENCAP, EGRESS, "vrf red");
+		lwt_ip_encap("encap_gre", EGRESS, "vrf red");
 
 	if (test__start_subtest("ingress"))
-		lwt_ip_encap(IPV4_ENCAP, INGRESS, "vrf red");
+		lwt_ip_encap("encap_gre", INGRESS, "vrf red");
 }
 
 void test_lwt_ip_encap_ipv6(void)
 {
 	if (test__start_subtest("egress"))
-		lwt_ip_encap(IPV6_ENCAP, EGRESS, "");
+		lwt_ip_encap("encap_gre6", EGRESS, "");
 
 	if (test__start_subtest("ingress"))
-		lwt_ip_encap(IPV6_ENCAP, INGRESS, "");
+		lwt_ip_encap("encap_gre6", INGRESS, "");
 }
 
 void test_lwt_ip_encap_ipv4(void)
 {
 	if (test__start_subtest("egress"))
-		lwt_ip_encap(IPV4_ENCAP, EGRESS, "");
+		lwt_ip_encap("encap_gre", EGRESS, "");
+
+	if (test__start_subtest("ingress"))
+		lwt_ip_encap("encap_gre", INGRESS, "");
+}
+
+void test_lwt_ip_encap_ipip(void)
+{
+	if (test__start_subtest("egress"))
+		lwt_ip_encap("encap_ipip", EGRESS, "");
 
 	if (test__start_subtest("ingress"))
-		lwt_ip_encap(IPV4_ENCAP, INGRESS, "");
+		lwt_ip_encap("encap_ipip", INGRESS, "");
+}
+
+/*
+ * An IPIP tunnel from NS1 (IP4_ADDR_1) to NS3 (IP4_ADDR_4) over the top
+ * route. NS2 forwards the TCP GSO packets of the tunnel through a LWT_XMIT
+ * program that encaps them with an IP/GRE header to IP4_ADDR_GRE.
+ *
+ *   TCP: TUN_1->[IPIP at NS1]->[GRE encap at NS2 xmit]->GRE:decap->
+ *        IPIP:decap->TUN_4
+ *   replies go TUN_4->[IPIP at NS3]->IPIP:decap at NS1->TUN_1
+ *
+ * TUN_1 is in 10.0.0.0/8: read as a TCP header, the inner IPv4 header has
+ * a data offset below 5 at the byte of its source address.
+ */
+void test_lwt_ip_encap_tunnel(void)
+{
+	char ns1[NETNS_NAME_SIZE] = NETNS_BASE "-1-";
+	char ns2[NETNS_NAME_SIZE] = NETNS_BASE "-2-";
+	char ns3[NETNS_NAME_SIZE] = NETNS_BASE "-3-";
+
+	if (!ASSERT_OK(create_ns(ns1, NETNS_NAME_SIZE), "create ns1"))
+		goto out;
+	if (!ASSERT_OK(create_ns(ns2, NETNS_NAME_SIZE), "create ns2"))
+		goto out;
+	if (!ASSERT_OK(create_ns(ns3, NETNS_NAME_SIZE), "create ns3"))
+		goto out;
+
+	if (!ASSERT_OK(setup_network(ns1, ns2, ns3, ""), "setup network"))
+		goto out;
+
+	SYS(out, "ip -n %s tunnel add ipip_out mode ipip local %s remote %s",
+	    ns1, IP4_ADDR_1, IP4_ADDR_4);
+	SYS(out, "ip -n %s link set ipip_out up", ns1);
+	SYS(out, "ip -n %s a add %s/32 dev ipip_out", ns1, IP4_ADDR_TUN_1);
+	SYS(out, "ip -n %s route add %s/32 dev ipip_out", ns1, IP4_ADDR_TUN_4);
+	SYS(out, "ip -n %s tunnel add ipip_in mode ipip local %s remote %s",
+	    ns3, IP4_ADDR_4, IP4_ADDR_1);
+	SYS(out, "ip -n %s link set ipip_in up", ns3);
+	SYS(out, "ip -n %s a add %s/32 dev ipip_in", ns3, IP4_ADDR_TUN_4);
+	SYS(out, "ip -n %s route add %s/32 dev ipip_in", ns3, IP4_ADDR_TUN_1);
+
+	/* NS2 reaches the tunnel end in NS3 only through the GRE encap */
+	SYS(out, "ip netns exec %s ethtool -K %s tx-gre-segmentation off",
+	    ns2, "veth3");
+	SYS(out, "ip -n %s route del %s/32 dev veth3", ns2, IP4_ADDR_DST);
+	SYS(out, "ip -n %s route add %s encap bpf xmit obj %s sec %s dev veth3",
+	    ns2, IP4_ADDR_DST, BPF_FILE, "encap_gre");
+
+	ASSERT_OK(test_gso_fix(ns1, ns3, AF_INET, IP4_ADDR_TUN_4), "test GSO");
+
+out:
+	SYS_NOFAIL("ip netns del %s", ns1);
+	SYS_NOFAIL("ip netns del %s", ns2);
+	SYS_NOFAIL("ip netns del %s", ns3);
 }
 
 /*
@@ -687,6 +762,7 @@ static void lwt_ip_encap_vxlan(bool ipv4_encap)
 	bpf_program__set_autoload(skel->progs.bpf_lwt_encap_gre6, false);
 	bpf_program__set_autoload(skel->progs.bpf_lwt_encap_vxlan, false);
 	bpf_program__set_autoload(skel->progs.bpf_lwt_encap_vxlan6, false);
+	bpf_program__set_autoload(skel->progs.bpf_lwt_encap_ipip, false);
 	bpf_program__set_autoload(skel->progs.fexit_lwt_push_ip_encap, true);
 	skel->rodata->tgt_ip_version = ipv4_encap ? 4 : 6;
 
diff --git a/tools/testing/selftests/bpf/progs/test_lwt_ip_encap.c b/tools/testing/selftests/bpf/progs/test_lwt_ip_encap.c
index 4a934fccf8f5b..3cf0995cdab05 100644
--- a/tools/testing/selftests/bpf/progs/test_lwt_ip_encap.c
+++ b/tools/testing/selftests/bpf/progs/test_lwt_ip_encap.c
@@ -189,6 +189,39 @@ int bpf_lwt_encap_vxlan6(struct __sk_buff *skb)
 	return BPF_LWT_REROUTE;
 }
 
+SEC("encap_ipip")
+int bpf_lwt_encap_ipip(struct __sk_buff *skb)
+{
+	struct iphdr iph;
+	int err;
+
+	memset(&iph, 0, sizeof(iph));
+
+	iph.ihl = 5;
+	iph.version = 4;
+	iph.ttl = 0x40;
+	if (skb->protocol == bpf_htons(ETH_P_IP))
+		iph.protocol = 4;  /* IPPROTO_IPIP */
+	else
+		iph.protocol = 41;  /* IPPROTO_IPV6 */
+#if __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
+	iph.saddr = 0x640110ac;  /* 172.16.1.100 */
+	iph.daddr = 0x641010ac;  /* 172.16.16.100 */
+#elif __BYTE_ORDER__ == __ORDER_BIG_ENDIAN__
+	iph.saddr = 0xac100164;  /* 172.16.1.100 */
+	iph.daddr = 0xac101064;  /* 172.16.16.100 */
+#else
+#error "Fix your compiler's __BYTE_ORDER__?!"
+#endif
+	iph.tot_len = bpf_htons(skb->len + sizeof(iph));
+
+	err = bpf_lwt_push_encap(skb, BPF_LWT_ENCAP_IP, &iph, sizeof(iph));
+	if (err)
+		return BPF_DROP;
+
+	return BPF_LWT_REROUTE;
+}
+
 volatile const int tgt_ip_version;
 
 __u16 transport_hdr = 0;
-- 
2.53.0

