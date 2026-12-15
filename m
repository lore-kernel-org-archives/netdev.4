Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378120;
	b=mNVl0DalP30lRdzyGFUKcbx8pgTiqglKyjBS93eXfqZK3dkDuBbZR4UoHkjlm9B80Qci
	 y4EMLmzu1Vdt0ZIQuAgVhcNFgQWF4TOpwNNoeUuuZR4Wx2EnLRfD2IWszGyNUS7U57GJW
	 aQAsiloQi65P9A7qOSOrUpDoEQOD/RyFN5+K+vgqug1mQ/na0IXMceX/Bv0jz+3UIiNfR
	 sJfV92j5pgo2yOHoR8Q+F6nDRwNZok7tVKdfmR9MVzE4l55JoOg1u+bHWcsvwXpMyF+SR
	 9zdZ5C3KJh+IYW2fsGEJ/OCAkLZPx7DpwPS47W1DiZmczLid70vI70ZPbubO8ZMGX6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cPKYubVPtNuvYo38lOedx88wMZta51YahfJ1jo3GhiE=;
	b=OSAQOcGgWaeodwY/TCs5cydz5gzApynTtKb10xwtVSNzY4GjD2gKY2jQFgWkWNnHyDEs
	 Im/7UZjFV4R4YAVDA+0vyA/fwucYMRjqmE1jNAMYr9AVC3VB8n4SOPGV6HvRFNwfFIamW
	 DWPkC0C+jI3Lme6tNebYOUMAQckDwj9YnJMLGewBtAqcoNJ40AIgSaunN5QkLPewIzTnG
	 CyG4ai3nS0r2dJtTj8MdSB6Daxu1K9lIqsOtXaZed/ReSYi9ikRax1WHoAkNyZEs9oCrH
	 KgsieoyaUKXsQqzVhPh3xq6BEwJvH3Du0zKEhj/jXP8ITZXt0VplGBYvHfh4RVRw/zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G9d7+qj8;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF7A606A6A3
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 23:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BF7A606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G9d7+qj8
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5365d26ccbdso13158111cf.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 15:42:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378119; x=1797982919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cPKYubVPtNuvYo38lOedx88wMZta51YahfJ1jo3GhiE=;
        b=G9d7+qj8nQW58nJT+qXttJZREBZbaisUkQ7XesTWxy9hRcbSJT4btuBwvPGV/tnW4y
         M98/tcW2gOlyriXgwhV1+Wd5amFeEPb34msI4J18sE27ZhHixf5e5xfnAnSHxm5JYs6z
         SQ0ttEyN3pjYa4bEVThxyOk5891lmbKy6cY8HV/T0KGlfLGhbS8u7SqVbWmVlQpTVl0h
         NDJSW05qNoR+tyCdA/sgux4Circ0/27J7gZrBMYY1PYGxqil6+Fwt1avSX17f5tYhwla
         YTbj1AaWsJf/OvmFes5fC4pOBMcVoKP8/e2A4SqHTjtP7Z1GTQQhZcsDKmJeRQDVw/1t
         px0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378119; x=1797982919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cPKYubVPtNuvYo38lOedx88wMZta51YahfJ1jo3GhiE=;
        b=JSQI0Sl7uFKJXdQVFUt6WdOBOnvNmfRHuWjGSp4bG5spCNNYks7wSdvqDCONadXORa
         bq50DadNwJmAq5B3GJmp4vhVZXm8R/pZ0Ce+AKNhWmtAK1G4WqUX0NKV/MzoQ6PPQemX
         wPkcZDuCNGFvFWMSBGM3gAVScKX90/8CCuxDKa1Yk9EbF58MNOApZnrzaNogLyvd3yAe
         6qjOTU4P4cqZo0DCYd7F0+808fZ5aOvxBLa02QzbjiWF6DzA7muRcPokr5cmkAAFdQn4
         9kjCSmeS2PcoUvMLVcVL18fKbyc0UvetDgHxX856AgMaYyDDfxL2g0+6MbunhWs+0+AB
         G61g==
X-Gm-Message-State: AB4q+uE0s6IdAQHhpH2XrkDBwThEjMDPhHszGnctkr2u5yl8OYre/Kh+
	leXotij7pUm5ZoNlhYwJulfyRN2QRN5Y17A8La/xZBS5Bo3qwwKASAF28oFF2cy7
X-Gm-Gg: AZFdTZdAFDRgWwkMQ/eAQeu05fKG+LkRitYKWOa3wG6oCqOltbzWgPC9Uw8F95nbcoh
	hfa2o7ZuRWwMssqVHZ3gzdyKpnyoGeWIhr48YKCwT2rjdnQRzbDxahZmfLY2UEgjhytcOKGbby+
	oB7xK5ChugDrBh3KSO1s2hU//m/f1PIN6Rf4DiAcrwcXk9kA/wnjV4wrUSQSZLl/Rs6aL3shxlQ
	QYEMoyx1TswgGVGPZEY4gwp11XttL+0hl362YW20VoPOFNbln0ZqjEfPoZJA56hKEBHUmuMGGTG
	cNDLFqIMnlQ6bYNRoVGM0JyFUj8qMzblQceYID8oO2cqpmPEg7+B7QKnElpcCNgmpZFKYhxjzLG
	TKDo4azDRdzi+geIClgImmi/F8nBMdVEhuOAKayzHko8tfH44KmPwwLVb8q2ljzIfo/h9awGYUU
	a+x6I8mYccJWHegaa1S7j6NMRWmGb90HmhmDtTC4Ylo0ieMGsBNAa2NG/1n9NDZADbZKJ+IS6+n
	fTrj1EriLC/JLEc97tPd+9fI8E7ORKlXTZH11lrKVwfZ4lGACqbQmEU8CWjeHG+/qTJjn2cWdyT
	3J5If2Lac5zSWau0ex1H76pQdNE=
X-Received: by 2002:a05:620a:4403:b0:94a:7baf:a2cb with SMTP id af79cd13be357-94d47c01768mr152969085a.80.1797378119389;
        Tue, 15 Dec 2026 15:41:59 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:33::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3aa7f91dsm60961285a.2.2026.12.15.15.41.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:41:58 -0800 (PST)
From: Mohsin Bashir <mohsin.bashr@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	juanlu@fastmail.com,
	bobbyeshleman@meta.com,
	dw@davidwei.uk,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 10/11] selftests: drv-net: tc_flower_police: Test policing with ntuple steering
Date: Tue, 15 Dec 2026 15:41:35 -0800
Message-ID: <20261215234136.574254-11-mohsin.bashr@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261215234136.574254-1-mohsin.bashr@gmail.com>
References: <20261215234136.574254-1-mohsin.bashr@gmail.com>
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

From: Mohsin Bashir <hmohsin@meta.com>

An ntuple rule and a policer can match the same flow, and a device may
implement both with a single classifier lookup. Add police_with_ntuple to
verify that, in either install order, the flow is rate limited and lands on
the ntuple queue. A device without ntuple filters, or one that rejects the
policer next to the ntuple rule, is reported as an expected failure. A
device that rejects the ntuple rule must still police the flow. A rejected
policer must not be left behind.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 118 +++++++++++++++++-
 1 file changed, 117 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index be4f1e204870..d41b2f7e4a14 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -11,7 +11,7 @@ from lib.py import ksft_run, ksft_exit, ksft_pr
 from lib.py import ksft_eq, ksft_ge
 from lib.py import ksft_disruptive, ksft_variants, KsftNamedVariant
 from lib.py import CmdExitFailure, KsftSkipEx, KsftXfailEx, KsftFailEx, NlError
-from lib.py import Iperf3Runner, NetDrvEpEnv, EthtoolFamily
+from lib.py import Iperf3Runner, NetDrvEpEnv, NetdevFamily, EthtoolFamily
 from lib.py import set_ethtool_feat
 from lib.py import cmd, ctl_file_write, defer, ethtool, ip, tc
 from lib.py import rand_ports, wait_file
@@ -570,6 +570,120 @@ def police_ring_size(cfg):
     _check_rate(got, RATE_MBIT, "after ring resize")
 
 
+def _set_rss_indir(cfg, ehdr, indir):
+    try:
+        cfg.ethnl.rss_set(ehdr | {"indir": indir})
+    except NlError as ex:
+        raise KsftXfailEx("Cannot change the RSS indirection table") from ex
+    defer(cfg.ethnl.rss_set, ehdr | {"indir": None})
+
+
+def _require_ntuple(cfg):
+    feats = ethtool(f"-k {cfg.ifname}", json=True)[0]
+    try:
+        set_ethtool_feat(cfg.ifname, feats, {"ntuple-filters": True})
+    except CmdExitFailure as ex:
+        raise KsftXfailEx("Cannot turn ntuple-filters on") from ex
+
+
+def _require_channels(cfg, ehdr, need):
+    try:
+        channels = cfg.ethnl.channels_get(ehdr)
+    except NlError as ex:
+        raise KsftXfailEx("channel-get not supported by device") from ex
+    cnt = channels.get("combined-count", 0)
+    if cnt >= need:
+        return cnt
+    if channels.get("combined-max", 0) < need:
+        raise KsftXfailEx(f"Need {need} combined channels")
+    try:
+        cfg.ethnl.channels_set(ehdr | {"combined-count": need})
+    except NlError as ex:
+        raise KsftXfailEx(f"Cannot set {need} combined channels") from ex
+    defer(wait_file, f"/sys/class/net/{cfg.ifname}/carrier",
+          lambda x: x.strip() == "1", deadline=30)
+    defer(cfg.ethnl.channels_set, ehdr | {"combined-count": cnt})
+    wait_file(f"/sys/class/net/{cfg.ifname}/carrier",
+              lambda x: x.strip() == "1", deadline=30)
+    return need
+
+
+def _rx_queue_pkts(cfg):
+    cfg.wait_hw_stats_settle()
+    try:
+        stats = cfg.netdevnl.qstats_get({"ifindex": cfg.ifindex,
+                                         "scope": ["queue"]}, dump=True)
+    except NlError as ex:
+        raise KsftXfailEx("Device does not report queue stats") from ex
+    pkts = {s["queue-id"]: s["rx-packets"] for s in stats
+            if s["queue-type"] == "rx" and "rx-packets" in s}
+    if not pkts:
+        raise KsftXfailEx("Device does not report RX packets per queue")
+    return pkts
+
+
+def _expected_pkts(mbit):
+    # The client sends for -t plus the -O second
+    return mbit * 1e6 * (MEASURE_SEC + 1) / 8 / IP6_PKT_LEN
+
+
+def _add_ntuple(cfg, flow):
+    res = cmd(f"ethtool -N {cfg.ifname} {flow}", fail=False)
+    if res.ret:
+        ksft_pr(res.stderr.strip())
+        raise KsftXfailEx("ntuple rule rejected")
+    defer(ethtool, f"-N {cfg.ifname} delete {int(res.stdout.split()[-1])}")
+
+
+@ksft_variants([
+    KsftNamedVariant("ntuple_first", True),
+    KsftNamedVariant("police_first", False),
+])
+def police_with_ntuple(cfg, ntuple_first):
+    """
+    Check that an ntuple rule and a police rule for the same flow both take
+    effect, whichever is installed first: the flow is policed and lands on
+    the ntuple queue.
+    """
+    _setup_clsact(cfg)
+    rule, dst = _dst_ip_rule(cfg)
+    _require_ntuple(cfg)
+    _rx_queue_pkts(cfg)
+
+    ehdr = {"header": {"dev-index": cfg.ifindex}}
+    queue = _require_channels(cfg, ehdr, 2) - 1
+    _set_rss_indir(cfg, ehdr, [0])
+
+    _check_baseline_rate(cfg)
+    flow = f"flow-type udp6 dst-ip {dst} action {queue}"
+    if ntuple_first:
+        _add_ntuple(cfg, flow)
+        added, err = _try_filter(cfg, rule, _police(RATE_MBIT), pref=10)
+        if not added:
+            _xfail_rejected(cfg, err, 10, "Policer next to the ntuple rule")
+    else:
+        _add_filter(cfg, rule, _police(RATE_MBIT), pref=10)
+        try:
+            _add_ntuple(cfg, flow)
+        except KsftXfailEx:
+            # Rejecting the ntuple rule must not break the policer
+            got = _iperf3(cfg, dst, OFFERED_MBIT)
+            if _check_rate(got, RATE_MBIT, "policer after ntuple rejection"):
+                raise
+            return
+
+    before = _rx_queue_pkts(cfg)
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    after = _rx_queue_pkts(cfg)
+    _check_rate(got, RATE_MBIT, "ntuple steered flow")
+
+    delta = {q: after[q] - before.get(q, 0) for q in after}
+    ksft_ge(delta.get(queue, 0), _expected_pkts(got) * 0.9,
+            f"Policed flow not on ntuple queue {queue}: {delta}")
+    idle = sum(delta.values()) - delta.get(0, 0) - delta.get(queue, 0)
+    ksft_eq(idle, 0, f"Traffic on queues other than 0 and {queue}: {delta}")
+
+
 def _link_down(cfg):
     ctl_file_write("/proc/sys/net/ipv6/conf/all/keep_addr_on_down", 1)
     ip(f"link set dev {cfg.ifname} down")
@@ -634,6 +748,7 @@ def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, sw_test=False) as cfg:
         cfg.ethnl = EthtoolFamily()
+        cfg.netdevnl = NetdevFamily()
         cfg.baseline = None
         ksft_run([offload_flags,
                   police_no_leak,
@@ -648,6 +763,7 @@ def main() -> None:
                   police_delete,
                   police_channels,
                   police_ring_size,
+                  police_with_ntuple,
                   police_link_flap,
                   police_add_while_down],
                  args=(cfg,))
-- 
2.53.1-Meta

