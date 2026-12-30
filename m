Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651691;
	b=SqUD8rBCwYVNTyNF0fuSn7I7SEPeW9NuNibfYelDGpSCosY/SvLuNcUDqkY6CW2IVzDM
	 4h0iILapf1cz05VxVw/YF/pQGRKy9roRYee9hhpdejysVZCx9H0WOn/zV8viyVsmIeMnm
	 hGU+U2xzA226GtfCsrgwIg0H+rt+eXTg0hklE1sOcV3sNBnfbKGp0HlLriY7hiBgzUmQc
	 9iwuYc28sHChr9U0kRm7750AQ46FmFwGPat9jSWiodDFOFfY/UBG+EHhvHa5ZacF5Kz6e
	 qDASZikiMBgDWnm3JPqU8OLvPnWEs2/HrjUvVGCWTXUftH2HXZKE/ielAK1yNSwtrOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KFgHrCm6Z6xbtbBXtFpuP8i7JI3xSZ92jqYW5DtOlfg=;
	b=P3bs0ByQr6ILflRUBSuiXbmyHFIivFNzNE2pV4s+1c9+eu+sX7f34ggVPoSRRu8zi+Z7
	 Pr/smJnF7JAHZ499cPSjGoJWRMkMkTUCLgxal264WH+cEwq1J7QKN0ytYGMKO9enIEsUD
	 SLqZWcgCeetzuj/dQAKmtfoY045rh3sxSW7yKeFFLu8JW3HINpy6h4TJ3XWol5J5ANj50
	 oOCVnT81Bbr+AKrKU37hUyZe1Lv6WSUN2JwHIC8qCOjL5cyX5wfhBiW0FcIJ92wKqNfQV
	 /mjMufhIPrDC+w+Dpmw8myHwIqMBw5VcRVI9Urga1aQyHNgrNGSI4p7dteaCH6NuNiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddmoKPw5;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6FBF606A685
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 17:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6FBF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddmoKPw5
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bba3b1ef79so3878390a91.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 09:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651690; x=1799256490; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KFgHrCm6Z6xbtbBXtFpuP8i7JI3xSZ92jqYW5DtOlfg=;
        b=ddmoKPw5HjOrk0fDuRcyK9sgnDEkSYt/eCeuWZBWM7pXyN8pwYVS9GMMV9DhHfygEr
         h4jtWggyqKNWvQqF6fpeMGyty5qkZ/fBRGNNscqQjlacVLALAE35lVbkAEVbjC7VbDxD
         pfqHSDvnP1UaviRp3EgJ5teQ4/x2Cvh3/Jy1nHgL9CJfvODobYEvTXiYPJemtEtUvlLn
         aWX6Hbyaxrurgck5f/PWI0f9nN2NYgcO/LrAdMT3tOgMQM9uuxJr4kdJTaIG4Desh3gM
         LJed2gBtEmvJ9eMPhTrID6ASNPtJtPzpaK8+61lStnQv57m+4Yo49xeWb9dsHO7TAUXR
         F3tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651690; x=1799256490;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KFgHrCm6Z6xbtbBXtFpuP8i7JI3xSZ92jqYW5DtOlfg=;
        b=psUgbNieaUdWpWcVLncq4KeN3LXDk2Yt9J8FpITVt+syjEkZeGmOtkTFnLRdmEvBX/
         OuVYN8D+K9oURxUK7V/25AoHJlbCkS0KUewyHJjzPTkrEfZrHdJj6F0luqgoTGuFcAov
         ezhoaK6FlVnaG4lRzxmgLhKvITqAS8w/qf86ss3i7c9ylO6uZQ8Vgunesabv2hrXf04S
         SuvYidnLOi+gd8qsDcjEtV/fiPercsBgQ9CS46FB/pTl9sa8GEGqHiTlXBzmVHJQkVko
         l0VnhLs7+5NCFHUmoLmEWZE8UF2w4og5JCAKwdmXAW9WjGAb31lKL2XM3bI4PHP5xfGd
         E8lA==
X-Forwarded-Encrypted: i=1; AL+hErHGFta9+zz7oPXeBE0iO8HvOebhMrGiVp2/ntfu+FwcZAaBifKvCzlzC7m+Ls/PVaWpRe6cuYM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGOatmK969G16pn+nAQZCXJgitCUc6eybK3wFA+WFYXbG8jZvZ
	bjjxi2rbqk2EP3ICvdMiE01UffY7N4OGzwWNvzACc8KAxRWkN6jxkKTa
X-Gm-Gg: AZFdTZeMd8DDLFYiRDhU7s1hYGGT6RRexUZVf2c/h3UZtgAyHlcBWenAipS2UEy/C02
	7eDxYxS7cqpnXy9n67XoFibbaNOb3Xzd/qQrLmP5AxDqHk00x5qT2Vh6OrLfW+QYFeMzT6HFtdB
	/ayp6KQgJq9mXchAM096URVsEcySuUde/INcipd2YSfhWoZgMmYv+0SQbfxWdL4Oi1spUsrZ1iI
	hS1kEUFveFPJx/P8xaHa9Vy6bueZH9lRh0/cp8D2R7VrHZ4OSXVv4Uui8lexyxzebj/akhJ4Lyu
	A3J6yR5NbUuuh6Rz6m0nGGChwizdATIOMLW4Cowq/vSHznDT/6IyPpj8dtLksM3rdTIksOvY10U
	bHftMQOCEcMWVaMMrh31oKKRaz3NAfFJq1MknLJHhJZPAPn7qTzXipW6dioxfZXRK/PJ3wt90eB
	CL5/twrgrb8H0KJ6BfaTWNzi4B0AEnth3GT63y9Uun8mE3LoQy4Q00Xj9pCQzg29o7OJ6UjNHMV
	rVCVA3rWb7P1zk9vJvvBd/ijyYSsCFqUBSylMViewFrRKDaU2SPceXfXzXRva2mDNQTNAcAC/py
	8w17GN24xrfATLk4+E4jGqnxm6KbMj26iszjTNsbW9BI717YRTQz
X-Received: by 2002:a17:90b:2742:b0:3b0:a1af:e4fa with SMTP id 98e67ed59e1d1-3bbbb48b6f4mr22704524a91.24.1798651689839;
        Wed, 30 Dec 2026 09:28:09 -0800 (PST)
Received: from cc-lxf.w453y.xyz ([59.164.88.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcdd41d7d7sm6853644a91.16.2026.12.30.09.28.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:28:09 -0800 (PST)
From: Abdul Wasey <w453y.me@gmail.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	netdev@vger.kernel.org,
	linux-sctp@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Mohit P. Tahiliani" <tahiliani@nitk.edu.in>
Subject: [PATCH net v2 2/2] selftests: net: sctp: test a peer restart in SHUTDOWN-RECEIVED state
Date: Wed, 30 Dec 2026 17:27:52 +0000
Message-ID: <20261230172752.26618-3-w453y.me@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230172752.26618-1-w453y.me@gmail.com>
References: <20261230172752.26618-1-w453y.me@gmail.com>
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

Restart the peer while the association is in SHUTDOWN-RECEIVED state. If
the socket was closed, or shut down for sending, the association has to
be shut down. If the socket is still open, it has to stay up. This is
also the case after shutdown() on a one-to-many socket, which doesn't
shut down its associations.

netem drops the data sent to the peer, to stay in this state, and the
ABORT sent by the peer, to hide the restart.

Signed-off-by: Abdul Wasey <w453y.me@gmail.com>
---
 tools/testing/selftests/net/.gitignore      |   1 +
 tools/testing/selftests/net/Makefile        |   2 +
 tools/testing/selftests/net/sctp_restart.c  | 244 ++++++++++++++++++++
 tools/testing/selftests/net/sctp_restart.sh | 100 ++++++++
 4 files changed, 347 insertions(+)
 create mode 100644 tools/testing/selftests/net/sctp_restart.c
 create mode 100755 tools/testing/selftests/net/sctp_restart.sh

diff --git a/tools/testing/selftests/net/.gitignore b/tools/testing/selftests/net/.gitignore
index 7a6993d204..03a6003584 100644
--- a/tools/testing/selftests/net/.gitignore
+++ b/tools/testing/selftests/net/.gitignore
@@ -36,6 +36,7 @@ reuseport_dualstack
 rxtimestamp
 sctp_hello
 sctp_ifwdtsn
+sctp_restart
 sk_bind_sendto_listen
 sk_connect_zero_addr
 sk_so_peek_off
diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 3c32ab1a79..a7bfcad30a 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -94,6 +94,7 @@ TEST_PROGS := \
 	run_netsocktests \
 	rxtimestamp.sh \
 	sctp_ifwdtsn.sh \
+	sctp_restart.sh \
 	sctp_vrf.sh \
 	skf_net_off.sh \
 	srv6_csum_complete_test.sh \
@@ -171,6 +172,7 @@ TEST_GEN_FILES := \
 	rxtimestamp \
 	sctp_hello \
 	sctp_ifwdtsn \
+	sctp_restart \
 	skf_net_off \
 	so_netns_cookie \
 	so_rcv_listener \
diff --git a/tools/testing/selftests/net/sctp_restart.c b/tools/testing/selftests/net/sctp_restart.c
new file mode 100644
index 0000000000..04003f9f04
--- /dev/null
+++ b/tools/testing/selftests/net/sctp_restart.c
@@ -0,0 +1,244 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Helper for sctp_restart.sh: restart the peer while the association is in
+ * SHUTDOWN-RECEIVED state, and check if it stays up.
+ *
+ * Runs in the local netns, the peer's sockets are created in the other. The
+ * local socket connects and doesn't listen: the peer can only connect to it
+ * by restarting the association.
+ */
+#include <errno.h>
+#include <fcntl.h>
+#include <sched.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <arpa/inet.h>
+#include <netinet/in.h>
+#include <sys/socket.h>
+#include <sys/time.h>
+#include <linux/sctp.h>
+
+#include "kselftest.h"
+
+#ifndef SOL_SCTP
+#define SOL_SCTP	132
+#endif
+
+#define LOCAL_ADDR	"10.0.0.1"
+#define PEER_ADDR	"10.0.0.2"
+#define LOCAL_PORT	5000
+#define PEER_PORT	5001
+
+static void die(const char *what)
+{
+	fprintf(stderr, "%s: %s\n", what, strerror(errno));
+	exit(KSFT_FAIL);
+}
+
+static void set_loss(const char *ns, bool on)
+{
+	char cmd[256];
+
+	if (on)
+		snprintf(cmd, sizeof(cmd),
+			 "tc -n %s qdisc add dev veth0 root netem loss 100%%",
+			 ns);
+	else
+		snprintf(cmd, sizeof(cmd), "tc -n %s qdisc del dev veth0 root",
+			 ns);
+	if (system(cmd)) {
+		fprintf(stderr, "failed: %s\n", cmd);
+		exit(KSFT_FAIL);
+	}
+}
+
+static int sctp_socket(int type, const char *addr, int port)
+{
+	struct sockaddr_in sa = {
+		.sin_family = AF_INET,
+		.sin_port = htons(port),
+	};
+	/* Don't retransmit the lost data during the test. */
+	struct sctp_rtoinfo rto = {
+		.srto_assoc_id = SCTP_FUTURE_ASSOC,
+		.srto_initial = 30000,
+		.srto_min = 30000,
+		.srto_max = 60000,
+	};
+	struct timeval tv = { .tv_sec = 2 };
+	int fd, one = 1;
+
+	fd = socket(AF_INET, type, IPPROTO_SCTP);
+	if (fd < 0)
+		die("socket");
+	if (setsockopt(fd, SOL_SCTP, SCTP_RTOINFO, &rto, sizeof(rto)))
+		die("SCTP_RTOINFO");
+	if (setsockopt(fd, SOL_SOCKET, SO_REUSEADDR, &one, sizeof(one)))
+		die("SO_REUSEADDR");
+	if (setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &tv, sizeof(tv)))
+		die("SO_RCVTIMEO");
+	inet_pton(AF_INET, addr, &sa.sin_addr);
+	if (bind(fd, (struct sockaddr *)&sa, sizeof(sa)))
+		die("bind");
+	return fd;
+}
+
+static void set_addr(struct sockaddr_in *sa, const char *addr, int port)
+{
+	memset(sa, 0, sizeof(*sa));
+	sa->sin_family = AF_INET;
+	sa->sin_port = htons(port);
+	inet_pton(AF_INET, addr, &sa->sin_addr);
+}
+
+static void do_connect(int fd, const char *addr, int port)
+{
+	struct sockaddr_in sa;
+
+	set_addr(&sa, addr, port);
+	if (connect(fd, (struct sockaddr *)&sa, sizeof(sa)))
+		die("connect");
+}
+
+static sctp_assoc_t get_assoc_id(int fd)
+{
+	char buf[sizeof(struct sctp_assoc_ids) + sizeof(sctp_assoc_t)];
+	struct sctp_assoc_ids *ids = (void *)buf;
+	socklen_t len = sizeof(buf);
+
+	if (getsockopt(fd, SOL_SCTP, SCTP_GET_ASSOC_ID_LIST, ids, &len))
+		die("SCTP_GET_ASSOC_ID_LIST");
+	if (ids->gaids_number_of_ids != 1) {
+		fprintf(stderr, "%u associations instead of 1\n",
+			ids->gaids_number_of_ids);
+		exit(KSFT_FAIL);
+	}
+	return ids->gaids_assoc_id[0];
+}
+
+/* Wait up to 2 seconds for the association to be in this state. */
+static bool wait_state(int fd, sctp_assoc_t id, int state)
+{
+	struct sctp_status st;
+	socklen_t len;
+	int i;
+
+	for (i = 0; i < 200; i++) {
+		memset(&st, 0, sizeof(st));
+		st.sstat_assoc_id = id;
+		len = sizeof(st);
+		if (getsockopt(fd, SOL_SCTP, SCTP_STATUS, &st, &len))
+			die("SCTP_STATUS");
+		if (st.sstat_state == state)
+			return true;
+		usleep(10000);
+	}
+	fprintf(stderr, "association in state %d instead of %d\n",
+		st.sstat_state, state);
+	return false;
+}
+
+int main(int argc, char **argv)
+{
+	struct linger abort_on_close = { .l_onoff = 1 };
+	const char *local, *peer, *style, *action;
+	int fd, lfd, pfd, local_ns, peer_ns;
+	struct sockaddr_in sa;
+	sctp_assoc_t id = 0;
+	bool many, want_up;
+	char path[256];
+	char buf[100];
+	ssize_t n;
+
+	if (argc != 6) {
+		fprintf(stderr, "usage: %s <local netns> <peer netns>\n"
+			"\t<one-to-one|one-to-many> <close|shutdown|open>\n"
+			"\t<up|down>\n", argv[0]);
+		return KSFT_FAIL;
+	}
+	local = argv[1];
+	peer = argv[2];
+	style = argv[3];
+	action = argv[4];
+	many = !strcmp(style, "one-to-many");
+	want_up = !strcmp(argv[5], "up");
+
+	local_ns = open("/proc/self/ns/net", O_RDONLY);
+	snprintf(path, sizeof(path), "/run/netns/%s", peer);
+	peer_ns = open(path, O_RDONLY);
+	if (local_ns < 0 || peer_ns < 0)
+		die("open netns");
+
+	if (setns(peer_ns, CLONE_NEWNET))
+		die("setns");
+	lfd = sctp_socket(SOCK_STREAM, PEER_ADDR, PEER_PORT);
+	if (listen(lfd, 1))
+		die("listen");
+
+	if (setns(local_ns, CLONE_NEWNET))
+		die("setns");
+	fd = sctp_socket(many ? SOCK_SEQPACKET : SOCK_STREAM, LOCAL_ADDR,
+			 LOCAL_PORT);
+	do_connect(fd, PEER_ADDR, PEER_PORT);
+	if (many)
+		id = get_assoc_id(fd);
+	pfd = accept(lfd, NULL, NULL);
+	if (pfd < 0)
+		die("accept");
+	close(lfd);
+
+	/* The data is lost: the association stays in SHUTDOWN-RECEIVED. */
+	set_loss(local, true);
+	memset(buf, 0, sizeof(buf));
+	set_addr(&sa, PEER_ADDR, PEER_PORT);
+	n = sendto(fd, buf, sizeof(buf), 0,
+		   many ? (struct sockaddr *)&sa : NULL, many ? sizeof(sa) : 0);
+	if (n != sizeof(buf))
+		die("send");
+	if (shutdown(pfd, SHUT_WR))
+		die("peer shutdown");
+	if (!wait_state(fd, id, SCTP_SHUTDOWN_RECEIVED))
+		return KSFT_FAIL;
+
+	if (!strcmp(action, "close")) {
+		if (close(fd))
+			die("close");
+	} else if (!strcmp(action, "shutdown")) {
+		/* ENOTCONN on a one-to-many socket, it can still be used. */
+		if (shutdown(fd, SHUT_WR) && !(many && errno == ENOTCONN))
+			die("shutdown");
+	}
+
+	/* The ABORT is lost: the peer goes away without a notice. */
+	set_loss(peer, true);
+	if (setsockopt(pfd, SOL_SOCKET, SO_LINGER, &abort_on_close,
+		       sizeof(abort_on_close)))
+		die("SO_LINGER");
+	close(pfd);
+	set_loss(peer, false);
+	set_loss(local, false);
+
+	if (setns(peer_ns, CLONE_NEWNET))
+		die("setns");
+	pfd = sctp_socket(SOCK_STREAM, PEER_ADDR, PEER_PORT);
+	do_connect(pfd, LOCAL_ADDR, LOCAL_PORT);
+
+	/* End of file: shut down. Nothing for 2 seconds: still up. */
+	n = recv(pfd, buf, sizeof(buf), 0);
+	if (n > 0 || (n < 0 && errno != EAGAIN)) {
+		fprintf(stderr, "peer: recv() returned %zd: %s\n", n,
+			n < 0 ? strerror(errno) : "unexpected data");
+		return KSFT_FAIL;
+	}
+	if ((n < 0) != want_up) {
+		fprintf(stderr, "%s, %s: the restarted association %s\n",
+			style, action, n ? "stays up" : "was shut down");
+		return KSFT_FAIL;
+	}
+	if (want_up && !wait_state(fd, id, SCTP_ESTABLISHED))
+		return KSFT_FAIL;
+	return KSFT_PASS;
+}
diff --git a/tools/testing/selftests/net/sctp_restart.sh b/tools/testing/selftests/net/sctp_restart.sh
new file mode 100755
index 0000000000..48263d3962
--- /dev/null
+++ b/tools/testing/selftests/net/sctp_restart.sh
@@ -0,0 +1,100 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# SCTP association restart by the peer in SHUTDOWN-RECEIVED state.
+#
+# TOPO: LOCAL_NS (veth0, 10.0.0.1) <---> (veth0, 10.0.0.2) PEER_NS
+#
+# The checks are done by sctp_restart, see there.
+
+source lib.sh
+
+ALL_TESTS="
+	test_closed
+	test_shutdown
+	test_open
+	test_many_closed
+	test_many_shutdown
+"
+
+setup()
+{
+	setup_ns LOCAL_NS PEER_NS || return
+	defer cleanup_all_ns
+
+	ip -n "$LOCAL_NS" link add veth0 type veth peer name veth0 \
+		netns "$PEER_NS" || return
+	ip -n "$LOCAL_NS" addr add 10.0.0.1/24 dev veth0 || return
+	ip -n "$PEER_NS" addr add 10.0.0.2/24 dev veth0 || return
+	ip -n "$LOCAL_NS" link set veth0 up || return
+	ip -n "$PEER_NS" link set veth0 up || return
+
+	tc -n "$LOCAL_NS" qdisc add dev veth0 root netem || return "$ksft_skip"
+	tc -n "$LOCAL_NS" qdisc del dev veth0 root
+}
+
+# $1: socket style, $2: what is done with the socket,
+# $3: the association after the restart, $4: description
+run_helper()
+{
+	local rc
+
+	RET=0
+	setup
+	rc=$?
+	if [ "$rc" -eq "$ksft_skip" ]; then
+		log_test_skip "$4" "no netns or netem"
+		return
+	fi
+	check_err "$rc" "setup failed"
+	if [ "$RET" -eq 0 ]; then
+		ip netns exec "$LOCAL_NS" \
+			./sctp_restart "$LOCAL_NS" "$PEER_NS" "$1" "$2" "$3"
+		check_err $?
+	fi
+	log_test "$4"
+}
+
+test_closed()
+{
+	run_helper one-to-one close down \
+		"restart on a closed socket is shut down"
+}
+
+test_shutdown()
+{
+	run_helper one-to-one shutdown down \
+		"restart after shutdown(SHUT_WR) is shut down"
+}
+
+test_open()
+{
+	run_helper one-to-one open up "restart on an open socket stays up"
+}
+
+test_many_closed()
+{
+	run_helper one-to-many close down \
+		"restart on a closed one-to-many socket is shut down"
+}
+
+# shutdown() does not shut down the association of a one-to-many socket
+test_many_shutdown()
+{
+	run_helper one-to-many shutdown up \
+		"restart after shutdown() on a one-to-many socket stays up"
+}
+
+require_command tc
+modprobe -q sctp
+if [ ! -d /proc/net/sctp ]; then
+	echo "SKIP: SCTP not available"
+	exit "$ksft_skip"
+fi
+modprobe -q sch_netem
+
+trap defer_scopes_cleanup EXIT
+
+tests_run
+
+exit "$EXIT_STATUS"
-- 
2.53.0

