Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332169;
	b=tbMfGXwOlXFAU2zKGaJUAyquzlGQUSuQKwEwMjjNuoQu5pF2+JKd5IYokhclanXjDX42
	 2HBbGlwXHs2qqyT5QB68u1PpQi3DBGQNpQjuhy09DdEefawZZqi0ZpOclnKiGfBIB5qBX
	 Wd2J+cxp3fWhZNnXF2lVs3mp5ZWpVFLy5WIsNEsYYea6Qc9W0C57XUQ9ND5KwcJZPzjPX
	 KRz1z8s5tkFO8sw7YiUriUD/iS6M2B1JGqmv3WTXRNaY5E+ipe+Ife73cu2gpcqKmnViJ
	 +07n7pNCphgtyk4wMOhE4yB/BPnzzvA1I6tO8/S0i5gbIDLc0VXyl5lFeBHJf7z6nUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=UWImy33VBYQsoZ3NPxxUQJK6Oy6rPA3GEmVNWjj8P10=;
	b=XyKJBmYgNGGESQfWXKfxqt+4rtWX+VyaXWEEtjA15lai/cpkJG55tQvc64XvNOzgqm8X
	 ZTedE/LeqEYIe/26YkiOz+OhrrxKsk0+8WMDjKuNaCmZLEiFpjkaLKkq+KPFbq9hped01
	 Bn0skFtyOjf5Gw6KeqLa4uzZQHp9x/apBgU55N4FfEIystreU1l1qKkghq66cNKfigOwG
	 beahGk7ziY6oVbAlt0sGUz0zzZagNCBpB0OkE3lcjkqhWaSo5ZZ9O30e/qUkKLb5usrkg
	 dz+0MQJ1PzouUl8xuxUsopkb4+hw/By6Nea9XTH9EYmSUWgFJom5GtAUv0aeBDf1C3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PEy1P6hx;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC3560A2630
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 21:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FC3560A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PEy1P6hx
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0578f1d51so3792325ad.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 13:09:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796332169; x=1796936969; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWImy33VBYQsoZ3NPxxUQJK6Oy6rPA3GEmVNWjj8P10=;
        b=PEy1P6hxzR78qzZIuGOTAIbo3+6VrWzKEWXgohQVQjo2LKn9lvK24r+zQ55IgRZKxi
         VHuJsl2leEipkjxreZ3ndc1DmRBM5jJ3gzjbRguQZE7PSEYvV9aSKyAWl7KLv6y2nxU+
         hTqpD9+mepS/INcWfWwwY8BmO7pIuk6U0BnOQ2csLD3V1kxPRzB05tocx6aQlpzLWLuJ
         1RW7qBawOypMkT1+iedHqldCyiLrdoidG6YDeOs+c/Yc5W7Y1n43ege5InXgtgndWIgq
         Z25npxF2byVvPVbL1YfUjrfhPklh0cP0NXF0eCIrYf+vrEvy8jOo9CKJqBWdJydD1P6z
         TZUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332169; x=1796936969;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWImy33VBYQsoZ3NPxxUQJK6Oy6rPA3GEmVNWjj8P10=;
        b=wSNOZPqqCcNXudQ7f92YQLjgFIF95E9Pe7SkKPKiQBxirYXLjpm8DFXheYsGhm3aGv
         Vl+MVMM52FvrT4AJpK/Q6bJFiZ6jkXdfka3PN2OU61HBGg69/qrtS3jcB3vlAq79sR6d
         mijROn4alrfhXNbxHGTmeRCj6Whh/OdiM2vWo0tJFOqwb+OvrFBWbQ7uQ1vjKOR2dVLJ
         x9dz5odd6Wv17RLeoQc98pUm9BC2uIx16kfp+/u+WRfccFcLBaahGn57y0iMopg2NH5W
         BuEGrqakREalR0TLmcU4fIjyOAPJCSWYjSulxvpVMvWnXs+AOfmDit6Un5ykvesbStod
         6/Yw==
X-Gm-Message-State: APuU4Z+2WEmm1DNImw1/P6xL1DJQt5bjHeepfWfqFxnMdsv391U77UFl
	JvC6HyHx3008Uz1CaUxO2rmDPzb51AVA/VM7lcIechYh8YEPGnemPnGbiNUiICCwKsj5JYEOOob
	Ci06Oo2MHzIPf9mg9ujUp5wNnqZ128Y6pUVM8KGZof22wKf/JLO6ifmkCV0BgwTPnCy2OViSifa
	lYKOLh/FkvHQqbJ6B1gGNiLrjhPu1jufw=
X-Received: from pjli24.prod.google.com ([2002:a17:90a:7e18:b0:3b5:4000:6cdb])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3a45:b0:3ac:4e18:2390
 with SMTP id 98e67ed59e1d1-3b41c8528f4mr46974535a91.7.1796332168375; Thu, 03
 Dec 2026 13:09:28 -0800 (PST)
Date: Thu,  3 Dec 2026 21:09:19 +0000
In-Reply-To: <cover.1796329894.git.tavip@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796329894.git.tavip@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <62d1a0251d6eef295df7215f274cce53dec2d6e9.1796329894.git.tavip@google.com>
Subject: [PATCH net 09/10] selftests: drv-net: devmem: test unreadable kTLS RX
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Mina Almasry <almasrymina@google.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add an end-to-end devmem.py protocol regression test covering unreadable
net_iov skbs on kTLS TLS_RX decryption, verifying that configuring
TLS_RX on a socket with queued unreadable devmem fragments rejects the
record cleanly with EFAULT.

Bind the devmem RX queue directly from Python rather than via ncdevmem
so the test owns the TCP socket and can install TLS_RX while unreadable
devmem fragments are already queued.

Assisted-by: LLM
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 .../selftests/drivers/net/hw/devmem.py        |   9 +-
 .../selftests/drivers/net/hw/devmem_lib.py    | 210 +++++++++++++++++-
 .../drivers/net/hw/lib/py/__init__.py         |  11 +-
 3 files changed, 221 insertions(+), 9 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/devmem.py b/tools/testing/selftests/drivers/net/hw/devmem.py
index 82c11ffc4add7..d15118060d261 100755
--- a/tools/testing/selftests/drivers/net/hw/devmem.py
+++ b/tools/testing/selftests/drivers/net/hw/devmem.py
@@ -3,7 +3,7 @@
 
 from os import path
 from devmem_lib import (setup_test, run_rx, run_tx, run_tx_chunks, run_rx_hds,
-                        run_rx_large_niov)
+                        run_rx_large_niov, run_rx_tls)
 from lib.py import ksft_run, ksft_exit, ksft_disruptive
 from lib.py import NetDrvEpEnv
 
@@ -36,12 +36,17 @@ def check_rx_large_niov(cfg) -> None:
     run_rx_large_niov(cfg)
 
 
+def check_rx_tls(cfg) -> None:
+    """Run the unreadable kTLS RX test."""
+    run_rx_tls(cfg)
+
+
 def main() -> None:
     """Run the devmem test cases."""
     with NetDrvEpEnv(__file__) as cfg:
         setup_test(cfg, path.abspath(path.dirname(__file__) + "/ncdevmem"))
         ksft_run([check_rx, check_tx, check_tx_chunks, check_rx_hds,
-                  check_rx_large_niov],
+                  check_rx_large_niov, check_rx_tls],
                  args=(cfg,))
     ksft_exit()
 
diff --git a/tools/testing/selftests/drivers/net/hw/devmem_lib.py b/tools/testing/selftests/drivers/net/hw/devmem_lib.py
index 71b916c161969..75199a01ca3fc 100644
--- a/tools/testing/selftests/drivers/net/hw/devmem_lib.py
+++ b/tools/testing/selftests/drivers/net/hw/devmem_lib.py
@@ -2,12 +2,18 @@
 # pylint: disable=invalid-name,too-many-arguments
 """Shared helpers for devmem TCP selftests."""
 
+import base64
+import errno
+import fcntl
 import os
 import re
+import socket
+import struct
+import termios
 
 from lib.py import (bkg, cmd, defer, ethtool, rand_port, wait_port_listen,
-                    ksft_eq, KsftSkipEx, NetNSEnter, EthtoolFamily,
-                    NetdevFamily)
+                    ksft_busy_wait, ksft_eq, ksft_raises, KsftSkipEx,
+                    CmdExitFailure, NetNSEnter, EthtoolFamily, NetdevFamily)
 
 
 RX_PAGE_SIZE_DEFAULT = 0
@@ -314,3 +320,203 @@ def run_rx_hds(cfg):
             cmd(f"dd if=/dev/zero bs={size} count=1 2>/dev/null | "
                 f"{socat}", host=cfg.remote, shell=True)
         ksft_eq(ncdevmem.ret, 0, f"HDS failed for payload size {size}")
+
+
+SOL_TLS = 282
+TLS_RX = 2
+TLS_1_2_VERSION = 0x0303
+TLS_CIPHER_AES_GCM_128 = 51
+TCP_ULP = 31
+UDMABUF_FLAGS_CLOEXEC = 0x01
+UDMABUF_CREATE = 0x40187542
+NUM_DEVMEM_PAGES = 16000
+
+
+class _Udmabuf:
+    """Small udmabuf wrapper for Python socket protocol tests."""
+
+    def __init__(self, size=None):
+        if size is None:
+            size = os.sysconf("SC_PAGE_SIZE") * NUM_DEVMEM_PAGES
+        self.size = size
+        self.dmabuf_fd = -1
+        self.devfd = -1
+        self.memfd = -1
+        try:
+            self.memfd = os.memfd_create("devmem-test", os.MFD_ALLOW_SEALING)
+            os.ftruncate(self.memfd, size)
+            fcntl.fcntl(self.memfd, fcntl.F_ADD_SEALS, fcntl.F_SEAL_SHRINK)
+            try:
+                self.devfd = os.open("/dev/udmabuf", os.O_RDONLY)
+            except OSError as e:
+                if e.errno in (errno.ENOENT, errno.ENODEV, errno.EACCES):
+                    raise KsftSkipEx(f"/dev/udmabuf unavailable: {e}") from e
+                raise
+            req = bytearray(struct.pack("IIQQ", self.memfd,
+                                        UDMABUF_FLAGS_CLOEXEC, 0, size))
+            self.dmabuf_fd = fcntl.ioctl(self.devfd, UDMABUF_CREATE, req)
+        except BaseException:
+            self.close()
+            raise
+
+    def close(self):
+        """Close file descriptors."""
+        for attr in ("dmabuf_fd", "devfd", "memfd"):
+            fd = getattr(self, attr, -1)
+            if fd >= 0:
+                os.close(fd)
+                setattr(self, attr, -1)
+
+
+def _restore_hds(ethnl, ifindex, orig_split, has_thresh, orig_thresh):
+    req = {'header': {'dev-index': ifindex}, 'tcp-data-split': 'unknown'}
+    if has_thresh:
+        req['hds-thresh'] = orig_thresh
+    ethnl.rings_set(req)
+    cur = ethnl.rings_get({'header': {'dev-index': ifindex}})
+    if cur.get('tcp-data-split') != orig_split:
+        ethnl.rings_set({'header': {'dev-index': ifindex},
+                         'tcp-data-split': orig_split})
+
+
+def _setup_devmem_rx_queue(cfg):
+    """Isolate and bind one devmem RX queue; return its queue ID."""
+    require_devmem(cfg)
+    ethnl = EthtoolFamily()
+    channels = ethnl.channels_get({'header': {'dev-index': cfg.ifindex}})
+    qcnt = channels.get('rx-count', 0) + channels.get('combined-count', 0)
+    if qcnt < 2:
+        raise KsftSkipEx("Test requires at least 2 RX queues")
+
+    rxq = qcnt - 1
+    ubuf = _Udmabuf()
+    defer(ubuf.close)
+
+    rings = ethnl.rings_get({'header': {'dev-index': cfg.ifindex}})
+    orig_split = rings.get('tcp-data-split', 'unknown')
+    has_thresh = 'hds-thresh' in rings
+    orig_thresh = rings.get('hds-thresh', 0)
+    req = {'header': {'dev-index': cfg.ifindex}, 'tcp-data-split': 'enabled'}
+    if has_thresh:
+        req['hds-thresh'] = 0
+    ethnl.rings_set(req)
+    defer(_restore_hds, ethnl, cfg.ifindex, orig_split, has_thresh,
+          orig_thresh)
+
+    ethtool(f"-X {cfg.ifname} equal {rxq}")
+    defer(ethtool, f"-X {cfg.ifname} default")
+
+    netdevnl = NetdevFamily()
+    netdevnl.bind_rx({
+        "ifindex": cfg.ifindex,
+        "fd": ubuf.dmabuf_fd,
+        "queues": [{"type": "rx", "id": rxq}],
+    })
+    defer(netdevnl.close)
+    return rxq
+
+
+def _steer_tcp_flow(cfg, port, rxq, src_port):
+    proto = f"tcp{cfg.addr_ipver}"
+    spec5 = (f"flow-type {proto} src-ip {cfg.remote_addr} dst-ip {cfg.addr} "
+             f"src-port {src_port} dst-port {port} queue {rxq}")
+    spec3 = (f"flow-type {proto} dst-ip {cfg.addr} dst-port {port} "
+             f"queue {rxq}")
+    try:
+        out = ethtool(f"-N {cfg.ifname} {spec5}").stdout
+    except CmdExitFailure:
+        out = ethtool(f"-N {cfg.ifname} {spec3}").stdout
+    rule_id = int(re.search(r"ID (\d+)", out).group(1))
+    defer(ethtool, f"-N {cfg.ifname} delete {rule_id}")
+    return rule_id
+
+
+def _remote_py(cfg, script, bg=False):
+    cfg.require_cmd("python3", local=False, remote=True)
+    b64 = base64.b64encode(script.encode("utf-8")).decode("ascii")
+    py_cmd = f"python3 -c 'import base64; exec(base64.b64decode(\"{b64}\"))'"
+    if bg:
+        return bkg(py_cmd, host=cfg.remote, exit_wait=True)
+    return cmd(py_cmd, host=cfg.remote)
+
+
+def _listen_tcp(cfg, port):
+    af = socket.AF_INET6 if cfg.addr_ipver == "6" else socket.AF_INET
+    srv = socket.socket(af, socket.SOCK_STREAM)
+    defer(srv.close)
+    srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
+    srv.settimeout(5.0)
+    srv.bind((cfg.addr, port))
+    srv.listen(1)
+    return srv, af
+
+
+def _tcp_inq(sock):
+    buf = fcntl.ioctl(sock.fileno(), termios.FIONREAD, b"\x00\x00\x00\x00")
+    return struct.unpack("i", buf)[0]
+
+
+def run_rx_tls(cfg):
+    """Verify kTLS RX rejects queued unreadable devmem skbs with EFAULT."""
+    rxq = _setup_devmem_rx_queue(cfg)
+    port = rand_port()
+    srv, af = _listen_tcp(cfg, port)
+
+    sender_script = f"""
+import socket
+s = socket.socket({int(af)}, socket.SOCK_STREAM)
+s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
+s.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
+s.bind(("{cfg.remote_addr}", 0))
+s.connect(("{cfg.addr}", {port}))
+s.sendall(b"\\x17\\x03\\x03\\x00\\x20" + (b"\\x05" * 8))
+s.recv(1)
+s.sendall(b"\\x11" * 24)
+try:
+    s.recv(1)
+except OSError:
+    pass
+s.close()
+"""
+    with _remote_py(cfg, sender_script, bg=True):
+        conn, peer = srv.accept()
+        defer(conn.close)
+        conn.settimeout(5.0)
+
+        ksft_busy_wait(lambda: _tcp_inq(conn) >= 13, deadline=5,
+                       comment="Timed out waiting for TLS header")
+        ksft_eq(len(conn.recv(13, socket.MSG_PEEK)), 13)
+
+        _steer_tcp_flow(cfg, port, rxq, peer[1])
+        conn.sendall(b"G")
+
+        ksft_busy_wait(lambda: _tcp_inq(conn) >= 37, deadline=5,
+                       comment="Timed out waiting for devmem TLS payload")
+        ksft_eq(_tcp_inq(conn), 37)
+
+        try:
+            conn.setsockopt(socket.IPPROTO_TCP, TCP_ULP, b"tls\x00")
+        except OSError as e:
+            if e.errno in (errno.ENOENT, errno.EOPNOTSUPP):
+                raise KsftSkipEx("TLS ULP is not available") from e
+            raise
+
+        crypto_info = struct.pack("=HH8s16s4s8s",
+                                  TLS_1_2_VERSION,
+                                  TLS_CIPHER_AES_GCM_128,
+                                  b"\x01" * 8,
+                                  b"\x02" * 16,
+                                  b"\x03" * 4,
+                                  b"\x04" * 8)
+        try:
+            conn.setsockopt(SOL_TLS, TLS_RX, crypto_info)
+        except OSError as e:
+            if e.errno in (errno.ENOENT, errno.EOPNOTSUPP):
+                raise KsftSkipEx("TLS_CIPHER_AES_GCM_128 unavailable") from e
+            raise
+
+        with ksft_raises(OSError) as cm:
+            conn.recv(64)
+        ksft_eq(cm.exception.errno, errno.EFAULT)
+        ksft_eq(conn.getsockopt(socket.SOL_SOCKET, socket.SO_ERROR), 0)
+        conn.close()
diff --git a/tools/testing/selftests/drivers/net/hw/lib/py/__init__.py b/tools/testing/selftests/drivers/net/hw/lib/py/__init__.py
index 4077f5f1a1be3..1f7df889726aa 100644
--- a/tools/testing/selftests/drivers/net/hw/lib/py/__init__.py
+++ b/tools/testing/selftests/drivers/net/hw/lib/py/__init__.py
@@ -29,8 +29,9 @@ try:
     from net.lib.py import KsftSkipEx, KsftFailEx, KsftXfailEx
     from net.lib.py import ksft_disruptive, ksft_exit, ksft_pr, ksft_run, \
         ksft_setup, ksft_variants, KsftNamedVariant
-    from net.lib.py import ksft_eq, ksft_ge, ksft_in, ksft_is, ksft_lt, \
-        ksft_ne, ksft_not_in, ksft_raises, ksft_true, ksft_gt, ksft_not_none
+    from net.lib.py import ksft_busy_wait, ksft_eq, ksft_ge, ksft_in, \
+        ksft_is, ksft_lt, ksft_ne, ksft_not_in, ksft_raises, ksft_true, \
+        ksft_gt, ksft_not_none
     from drivers.net.lib.py import set_ethtool_feat
     from drivers.net.lib.py import GenerateTraffic, Remote, Iperf3Runner
     from drivers.net.lib.py import NetDrvEnv, NetDrvEpEnv, NetDrvContEnv
@@ -46,9 +47,9 @@ try:
                "KsftSkipEx", "KsftFailEx", "KsftXfailEx",
                "ksft_disruptive", "ksft_exit", "ksft_pr", "ksft_run",
                "ksft_setup", "ksft_variants", "KsftNamedVariant",
-               "ksft_eq", "ksft_ge", "ksft_in", "ksft_is", "ksft_lt",
-               "ksft_ne", "ksft_not_in", "ksft_raises", "ksft_true", "ksft_gt",
-               "ksft_not_none", "ksft_not_none",
+               "ksft_busy_wait", "ksft_eq", "ksft_ge", "ksft_in", "ksft_is",
+               "ksft_lt", "ksft_ne", "ksft_not_in", "ksft_raises", "ksft_true",
+               "ksft_gt", "ksft_not_none", "ksft_not_none",
                "NetDrvEnv", "NetDrvEpEnv", "NetDrvContEnv", "GenerateTraffic",
                "Remote", "Iperf3Runner", "set_ethtool_feat"]
 except ModuleNotFoundError as e:
-- 
2.56.1.915.g69d5ec7298-goog

