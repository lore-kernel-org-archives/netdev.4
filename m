Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798754847;
	b=vQumvEycb/B6ByT22OYaSbdEoDpBwKuu85n3WsbYKuk9iFzBUpHUw1OO1mdqVmLf7570
	 ITHw7AvQQ/ugoGkvhSIdnzWcHjfd2vRIoHjT0qngBcg8tNEFef692MxciWw8+qIHEkIK0
	 fFw34HdiUkQ0ZYfbC+1sxlPj5ZT4i7U8K838fWH9vDIt/TY4i1YkLoOr86ABiD7q6YSCp
	 g4avFp0jy5CKARW8OrbP9uyi/PVbiHPChZlenTP8BAGp8dSSpUddWt8Se12ojOmbmtH8i
	 nIrxcAj12xkQqQCoU0ylvSKGrFtIF8mGqrjFpmGeo0kFQ1XwXUdJ1EsQ+FqLAqfl3aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798754847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=d/2qSiRVxPPAaZWpL4rqI4vyt+rE4K72ltfsV8w045U=;
	b=tVRI6Ic5thGCf2eHyRWTmirawJQ2qV4BkuT3cknj/FqxNUdreXwRuMi+Ny+81Iq65kSM
	 i3smeD0xp0rOvPsT2wVK1erF2dnqIB7cPtaNFwzGmb7P4oDfeVSjavqHQkbdWAndb/3IH
	 RE3ekaATgqBPys62t079UW/ASQqncHXVp5ldp17OoFjruEB9/8RAQ/p5aqgTD0Gzkfquy
	 1m66r8VhtAFrNflkO8w7JZLsq0Fd0BkX7eA0hXEkj0vwl0juzgqV4zvBlWlPtzvS7aYEM
	 l6/CvDQAjKI24TDPMbbjZr+y2TitSNaGKEe1N1XjV42M6ncFJ8yrfbhWV28n4UUWchw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=GEfc4PoP;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C07C606A684
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 22:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C07C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=GEfc4PoP
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3bba3c1e0ccso3608681a91.3
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 14:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798754846; x=1799359646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d/2qSiRVxPPAaZWpL4rqI4vyt+rE4K72ltfsV8w045U=;
        b=GEfc4PoPv7lX2wsRB4h2m/DJ9KSFCtJhAqigRgz6/02Dk6rFOlCLQvqZ3bWieMdslO
         M0M4thvA3AFAB3wIW4YqcfsBY8eB3h2+rcrpvGx0vsDZPpISEl6O2Id3RYaEvOm9et0a
         D6vmBBfzNabUIyoQ4Lhx1N/m+M/r86e7U5gW/VFHKFEJH6eMyrunVrhK2o7vJYgB3fM8
         DXV6EHC+5pgW4DGhwtGR+bBWjeHWCCZvbnZE9VLzZAQte1KvnT8c7ZO7pxyxudPUrTBR
         Azo3qTSV4LDSCgbicFtN7F+eoLxYysFAK9h6svQqLNZS97HAGTCZLy+hB0kDEyBYXPBz
         UdCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798754846; x=1799359646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d/2qSiRVxPPAaZWpL4rqI4vyt+rE4K72ltfsV8w045U=;
        b=lrKJJj1lq/TfQK0wcRf9DDOGlAO/Sw6Pn7f9ntIXrNfOvIH1o7ItnEEVVyiwtbE//q
         1sLEbvPlIBmFBSpqwIG/Tey0AdTwwa8jtoVzGytnpPatZhNBNJROOyN4UbCy2Kth6hZg
         Me7bjmLjdiUU8vzZ0d2Somt1SChmeS8Yg8o12xoxUt7VpNwB5XXHEvK6G1N2AIsz/RNp
         WfQU10tpbQPwNJNTuGqO25BJAD107YvpzifS+fVF87WzlWjHPulU4QCFHUeJQakr+LUj
         121/VuVpzYmT98Javk9+/Efmy5K5DKsvHCZkjpzzgJN3yn/P9yyZJ8yRK83Kg5/3FirO
         oXQg==
X-Gm-Message-State: AB4q+uFvsfL1VRVxPWdxryrY4IybRoKvgPkfrnUbuaCzRpZxLITT2dUr
	8XGLhurEbeZDibZBFK26kGBIrEfdc42VjDtmosd3j5TClr6Sh6679LrhyQQQDcU0t9y4I+QIfR3
	B23uD81oyG8JVEyrGNde40UqHORv1usWo+sSo
X-Gm-Gg: AZFdTZdnreNTMoAQdyaoowNGavQzKyrW8FSfLleaU3ub6zYBaEXC4nRHBRWIMYpdlOc
	URjSTIvSEnSSj+rhAagnmn39KW+YA3aObpydr/36pGlxhRsD26tMufpQXA66/dIgeStK1hXwnND
	JV9PU//m83zwD4PsyyBgXSA3QfaCXLz4DZXFxEfHYKN44WBiVifd4Npt4C8roXIbBpjl8pi0m/I
	/Jnclum9tcFs14eI19w1vhhvAzyTGXwnO2iXYO9OpjBi+fcrFBFWbIjLQmbzrdkzEltfnMJDYA+
	lPWWsmQzssGig+HcUdqSlaBKtDv1yS/4EoOGSDoGRX2YzSZPGXNjvSNM7anRrVEvOI1OzmFBujI
	p9qm8Ve9Emf1bjbFLJi9kDquwBYyd9P6SS31xBNx8SoH83A==
X-Received: by 2002:a17:90b:4c92:b0:3bb:ad97:4c25 with SMTP id 98e67ed59e1d1-3bbbbbd0e86mr24835528a91.67.1798754846329;
        Thu, 31 Dec 2026 14:07:26 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([208.88.159.129])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9c8beb564sm27165681a91.2.2026.12.31.14.07.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:07:26 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [10.17.2.234])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 7CD7E40115;
	Thu, 31 Dec 2026 15:07:25 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 797D3DC08EA; Thu, 31 Dec 2026 15:07:25 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Joe Damato <joe@dama.to>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	Shuah Khan <shuah@kernel.org>
Subject: [PATCH net v6 10/10] selftests: net: test RX-only TLS offload across a link flap
Date: Thu, 31 Dec 2026 15:03:47 -0700
Message-ID: <20261231220634.2990932-11-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261231220634.2990932-1-rjethwani@purestorage.com>
References: <20261231220634.2990932-1-rjethwani@purestorage.com>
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

Losing RX offload must not block writes on sockets without hardware
TX. Bounce the idle NIC midway through an echo and check that the
client can still send plaintext or software-encrypted TLS records.
Without commit f9114ce75b59 ("net/tls: don't use the TX software
fallback for RX-only sockets"), device-down installs the TX fallback
on these sockets, so TCP rejects their writes after the flap.

For plaintext, -X installs only TLS_RX on the client and TLS_TX on
the server. For software kTLS, disable TX offload on the client and
verify that it installed no hardware TX context.

Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 .../testing/selftests/drivers/net/README.rst  |  6 +-
 .../selftests/drivers/net/hw/tls_hw_offload.c | 20 ++++-
 .../drivers/net/hw/tls_hw_offload.py          | 81 ++++++++++++++-----
 3 files changed, 82 insertions(+), 25 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/README.rst b/tools/testing/selftests/drivers/net/README.rst
index cbecaeb5402c..8363ecddedb8 100644
--- a/tools/testing/selftests/drivers/net/README.rst
+++ b/tools/testing/selftests/drivers/net/README.rst
@@ -82,9 +82,9 @@ a second unusable while waiting for DAD to finish.
 Dedicated NETIF
 ~~~~~~~~~~~~~~~
 
-The TLS bond and ipvlan reroute tests require a dedicated ``NETIF``.
-Do not stack other devices on ``NETIF``, even in another network
-namespace: the tests can only check their own.
+The TLS bond, RX-only link flap and ipvlan reroute tests require a
+dedicated ``NETIF``. Do not stack other devices on ``NETIF``, even in
+another network namespace: the tests can only check their own.
 
 The bond and ipvlan tests require an on-link peer. The bond tests move
 the configured ``LOCAL_V4`` and ``LOCAL_V6`` addresses to a temporary
diff --git a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c
index a8802750c096..0417e4e86bd3 100644
--- a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c
+++ b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c
@@ -92,6 +92,7 @@ static int verbose;
 static int pause_mid;
 static int cap_rto;
 static int send_race;
+static int plain_tx;
 
 #define RACE_PLAIN_LEN		(1 << 20)
 #define RACE_TLS_LEN		16384
@@ -346,7 +347,7 @@ static int client_connect_tls(void)
 	if (setup_tls_ulp(csk) < 0)
 		goto err;
 
-	if (install_tls_key(csk, TLS_TX, cipher_type) < 0 ||
+	if ((!plain_tx && install_tls_key(csk, TLS_TX, cipher_type) < 0) ||
 	    install_tls_key(csk, TLS_RX, cipher_type) < 0)
 		goto err;
 
@@ -568,7 +569,7 @@ static int server_accept_tls(int *lsk_out)
 		goto err;
 
 	if (install_tls_key(csk, TLS_TX, cipher_type) < 0 ||
-	    install_tls_key(csk, TLS_RX, cipher_type) < 0)
+	    (!plain_tx && install_tls_key(csk, TLS_RX, cipher_type) < 0))
 		goto err;
 
 	set_io_timeouts(csk);
@@ -611,7 +612,8 @@ static int do_server(void)
 
 	/* Echo everything back; the client verifies each echo. */
 	while (1) {
-		record_type = 0;
+		/* Plain TCP has no record type cmsg. */
+		record_type = plain_tx ? TLS_RECORD_TYPE_DATA : 0;
 		n = recv_tls_message(csk, buf, buf_size, &record_type);
 		if (n == 0) {
 			printf("Connection closed by client\n");
@@ -1279,6 +1281,8 @@ static void print_usage(const char *prog)
 	printf("  -L            Install TLS_TX while a send() is blocked;\n"
 	       "                exit %d if that could not be set up\n",
 	       RACE_EXIT_PRECOND);
+	printf("  -X            The client sends plaintext: it installs only\n"
+	       "                TLS_RX and the server only TLS_TX\n");
 	printf("  -V            Verbose: log every iteration\n");
 	printf("  -h            Show this help message\n");
 	printf("\nExample:\n");
@@ -1316,7 +1320,7 @@ int main(int argc, char *argv[])
 	is_server = !strcmp(argv[1], "server");
 
 	optind = 2; /* skip subcommand */
-	while ((opt = getopt(argc, argv, "s:p:b:r:c:v:n:t:T:LPRV46h")) != -1) {
+	while ((opt = getopt(argc, argv, "s:p:b:r:c:v:n:t:T:LPRVX46h")) != -1) {
 		switch (opt) {
 		case 's':
 			server_ip = optarg;
@@ -1393,6 +1397,9 @@ int main(int argc, char *argv[])
 					  &num_iterations) < 0)
 				return 1;
 			break;
+		case 'X':
+			plain_tx = 1;
+			break;
 		case 'h':
 			print_usage(argv[0]);
 			return 0;
@@ -1423,6 +1430,11 @@ int main(int argc, char *argv[])
 		return 1;
 	}
 
+	if (plain_tx && (test_record_type || send_race)) {
+		printf("ERROR: -X cannot be combined with -t or -L\n");
+		return 1;
+	}
+
 	if (test_record_type && random_size_max) {
 		printf("ERROR: -t cannot be combined with -r\n");
 		return 1;
diff --git a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
index e966aa99b6d5..eddf08c003a7 100755
--- a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
+++ b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
@@ -215,17 +215,12 @@ def check_path(before, after, direction, role, require_hw):
                         f"(Device={dev}, Sw={sw})")
 
 
-def verify_tls_counters(stats_before, stats_after, is_dut, hw_directions=()):
-    """Verify TLS counters on one side of the connection.
-
-    is_dut: True for the local DUT.
-    hw_directions: DUT directions with enabled HW offload; other directions
-           may use SW kTLS but still undergo activity and error checks.
-    """
+def verify_tls_counters(stats_before, stats_after, is_dut, hw_directions=(),
+                        directions=('Tx', 'Rx')):
+    """Check active kTLS directions, requiring hardware only on the DUT."""
     role = 'DUT' if is_dut else 'Peer'
 
-    # Echo mode drives both directions on both sides.
-    for direction in ('Tx', 'Rx'):
+    for direction in directions:
         check_path(stats_before, stats_after, direction, role,
                    require_hw=is_dut and direction in hw_directions)
 
@@ -236,7 +231,7 @@ def verify_tls_counters(stats_before, stats_after, is_dut, hw_directions=()):
 def run_tls_test(cfg, cipher="128", tls_version="1.2",
                  buffer_size=None, random_max=None, ipver="4",
                  record_type=None, pause=None, cap_rto=False,
-                 num_iterations=None):
+                 num_iterations=None, dut_tx="hw"):
     """Run the TLS offload test.
 
     The DUT runs the TLS client and the remote runs the echo server.
@@ -250,11 +245,8 @@ def run_tls_test(cfg, cipher="128", tls_version="1.2",
            return a background task to reap. Call require_rto_cap()
            before requesting cap_rto.
 
-    The DUT (local) is the kernel under test; the remote is just a traffic
-    source/sink and may run any kernel without HW offload. Both sides run
-    kTLS because TLS is pairwise, but verify_tls_counters() requires HW
-    offload only in enabled DUT directions. The peer and the DUT's other
-    direction may use SW kTLS.
+    dut_tx: 'hw' uses the enabled offloads. For 'sw', the caller must
+            disable TX offload. With 'plain', only the reply uses TLS.
     """
     require_tls_setup(cfg)
 
@@ -263,6 +255,8 @@ def run_tls_test(cfg, cipher="128", tls_version="1.2",
     # Echo exercises both directions, allowing SW in a direction without
     # HW support.
     hw_directions = tuple(d for d in ('Tx', 'Rx') if d in cfg.tls_hw_directions)
+    if dut_tx != "hw":
+        hw_directions = tuple(d for d in hw_directions if d != 'Tx')
 
     if record_type and 'Tx' not in hw_directions:
         raise KsftSkipEx("Record-type regression requires DUT TLS TX offload")
@@ -281,6 +275,8 @@ def run_tls_test(cfg, cipher="128", tls_version="1.2",
         server_parts.append(f"-b {send_size}")
     if record_type:
         server_parts.append(f"-t {record_type}")
+    if dut_tx == "plain":
+        server_parts.append("-X")
     server_cmd = " ".join(server_parts)
 
     client_parts = [f"{cfg.bin_local} client -s {cfg.remote_addr_v[ipver]}",
@@ -297,6 +293,8 @@ def run_tls_test(cfg, cipher="128", tls_version="1.2",
         client_parts += ["-P", io_opt]
     if cap_rto:
         client_parts.append("-R")
+    if dut_tx == "plain":
+        client_parts.append("-X")
     client_cmd = " ".join(client_parts)
 
     stats_before_local = read_tls_stats()
@@ -339,10 +337,17 @@ def run_tls_test(cfg, cipher="128", tls_version="1.2",
     stats_after_remote = read_tls_stats(host=cfg.remote)
     nic_after = nic_paused if pause else read_nic_stats(cfg)
 
+    plain = dut_tx == "plain"
     verify_tls_counters(stats_before_local, stats_after_local, is_dut=True,
-                        hw_directions=hw_directions)
+                        hw_directions=hw_directions,
+                        directions=('Rx',) if plain else ('Tx', 'Rx'))
+    if dut_tx == "sw":
+        dev = stat_diff(stats_before_local, stats_after_local, 'TlsTxDevice')
+        ksft_eq(dev, 0, comment=f"DUT Tx: HW offload engaged ({dev}) "
+                                "although it was turned off")
     check_hw_crypto(cfg, nic_before, nic_after, hw_directions)
-    verify_tls_counters(stats_before_remote, stats_after_remote, is_dut=False)
+    verify_tls_counters(stats_before_remote, stats_after_remote, is_dut=False,
+                        directions=('Tx',) if plain else ('Tx', 'Rx'))
 
 
 # The cipher/version matrix runs over IPv4; the socket setup is the only
@@ -992,6 +997,45 @@ def test_tls_offload_upper_reroute(cfg):
                     f"({sent} bytes)")
 
 
+def bounce_port(cfg, addrs):
+    """Bounce the idle NIC and restore addresses lost on link-down."""
+    def bounce(_cfg, _port):
+        ip(f"link set dev {cfg.ifname} down")
+        restore_port(cfg, addrs, None)
+        # Share one deadline: the server's I/O timeout allows only one.
+        end = time.monotonic() + BOND_READY_DEADLINE_S
+
+        def left():
+            return max(end - time.monotonic(), 0)
+
+        wait_carrier(cfg.ifname, deadline=left())
+        wait_usable(cfg.ifname, addrs, deadline=left())
+        wait_reachable(cfg.ifname, cfg.remote_addr_v["4"],
+                       src=cfg.addr_v["4"], deadline=left())
+    return bounce
+
+
+@ksft_variants([
+    KsftNamedVariant("plain_tx", "plain"),
+    KsftNamedVariant("sw_tx", "sw"),
+])
+@ksft_disruptive
+def test_tls_offload_rx_only_bounce(cfg, dut_tx):
+    """Losing RX offload must not block plaintext or software kTLS TX."""
+    require_tls_setup(cfg)
+    if 'Rx' not in cfg.tls_hw_directions:
+        raise KsftSkipEx("RX-only bounce requires DUT TLS RX offload")
+    cfg.require_ipver("4")
+    addrs = declared_addrs(cfg)
+    require_dedicated_port(cfg, addrs)
+    retry = defer(restore_port, cfg, addrs, None)
+    defer(restore_port, cfg, addrs, retry)
+    if dut_tx == "sw" and 'Tx' in cfg.tls_hw_directions:
+        ethtool(f"-K {cfg.ifname} tls-hw-tx-offload off")
+        defer(ethtool, f"-K {cfg.ifname} tls-hw-tx-offload on")
+    run_tls_test(cfg, pause=bounce_port(cfg, addrs), dut_tx=dut_tx)
+
+
 def main() -> None:
     """Set up the DUT/peer environment and run the offload test suites."""
     with NetDrvEpEnv(__file__) as cfg:
@@ -1003,7 +1047,8 @@ def main() -> None:
         ksft_run([test_tls_offload, test_tls_offload_sizes,
                   test_tls_offload_record_type,
                   test_tls_offload_tx_send_race,
-                  test_tls_offload_upper_reroute, test_tls_offload_bond,
+                  test_tls_offload_upper_reroute,
+                  test_tls_offload_rx_only_bounce, test_tls_offload_bond,
                   test_tls_offload_bond_bounce], args=(cfg, ))
     ksft_exit()
 
-- 
2.50.1

