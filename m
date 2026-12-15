Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378124;
	b=KOPQjBBkF2HQ0FpbjCL3FdOPe+jq66sTuxKDm1GeqrorR8bcYDjX6nGaQtLteWUJJzSg
	 DHfAat9V/wok/keRdoiZIDU/8P3yUriCoKMg6kZ97MtmIHANsBx/qzQtY5MAxpADeYMpZ
	 0+30cfIT/mLoDpsDu61Ff/PST4IRiORwYX/4bJEfH9v79RsyqiRKZ65sAPEVh7n8bSyCv
	 5swULK+OIJDEVagqC65YDhVYxsw4Z//pKFf27DdCNaujmuqGDXAnoD/13UZXzz66mlGXT
	 /v85C8tCfuC2NhU/n7dS/B7Al2EV9Cf8AjnzCFxlnGxnEl0R3OAo5tHYXq+L4kV3ryw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NUU+qF4UsQtoGmN5Dx0UblkA6muYBYCumIOM+TEViNE=;
	b=5OHqi+86qm9XM+P07dVCYpiF3XQGx+IWZYuMCU3nq+MHHBKspcTBdk8kOd01CxrDKsJd
	 EPv/zdATgzQCDcruR1E6unCt74StNKjWrxtpFyFQ3rdK6ib/bsbkgtZTbJ8yhkcDpjfRQ
	 zwBbK7cDWzwU491GAT2qO1fyvJA7ndomxA6QnunIwOueHEBXH+y1doRjMVGsLhZEBtQgr
	 AqmK25eTokP5fMfwT3ic/y4bsKtMODJL2lZn3YIC7rj9/cauhwU8NK1AnXJtpqISGT3OI
	 GiJfw+7iexOP6YF7n6l0YgOt3IGc3UW/MnT8n4KnVpvzs/4FCcN41g1vR/jaWC6X3xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IF8UmMc7;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3070606A6BB
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 23:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3070606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IF8UmMc7
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-923e49b8d97so9435566d6.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 15:42:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378123; x=1797982923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NUU+qF4UsQtoGmN5Dx0UblkA6muYBYCumIOM+TEViNE=;
        b=IF8UmMc7NEtPsNkkrDHNbQ3O77C9ADHMZdkGEozpW8+fSuGzGTZyoQI4xKqxprqoWy
         IBRH7kXBPvNb5b7ag9OXT6mxAFuJy3TrVvCSo3HmQUEKpdVPArC57id+Yo6YLDvBXDtg
         UB+119E0qPZMqCiCVtqQsdmrWD52aiiRdNVDTZZP8aIkyWBaaOSfZ7KamlRi2Us3XHJL
         K1HeKKYyWnw0HlrgsZwNr5J5x/upr/jMmPezTXwyXDpUSElLil3qnqSrr+rSVfi/Fxbl
         IRC6T5T7m2mBvbXX34+f1yl6JZV/aCwHrV9rT/yQ6X0VMTV4f6yNEv8kOeEfvk0NrbZb
         MRpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378123; x=1797982923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NUU+qF4UsQtoGmN5Dx0UblkA6muYBYCumIOM+TEViNE=;
        b=PMpWNMRcHK6xOpMA14llgCXC5U9ttCugu2WgRPo/ZgDw82nl1LOqVTUeZixCJKVprx
         v9k3RaRCXtdlef+kmb6L9uStkVYCZBEd/n60JO7S3raGnIhWFf5GE6GuHAvIZ+GA9Ed8
         zG/wX+9/KUqddBX9eyoGvYwSYyQoplA1b+sHss6eHN+127AhtbcO3tVJ8Erma403JGe5
         Asjv2nJJ8/21ONbi2RnsghNqTF9qUfp/0SqN7PZ8RNEL6lo/Hhg1MFtg29eftAyoVJzx
         5At6/4HDLrf3ZXt30G33PRzzheIhzcUbcLHd5s1+bhPZ/EOPyXhHiDpkC6MrKDNcw9zw
         uVVw==
X-Gm-Message-State: AB4q+uE4IysEjzRmck1iRTLQuBn9ld1FvRDlZv/KxeqrJpRgcy6+l2dy
	LwbNlC1nmA5NrxOteIvRJkTvlTqcXKxZQcINyCknT7momNdVyXwIpbJBNzn8TxJx
X-Gm-Gg: AZFdTZf7cilcnH4roxyOspk0oC8P6G/FLhgpag9ijxfxgsuUe/6taNT+5RthyVgtSYn
	uJS25HujgVkQRPzdcGGrvNK3muEew+/EkeVm4c2/up3hzLh+JCWzm/5AMtleeEkk7ZHWEzXYraM
	8Io/8GNWb8iVMa2excJmqj4cll9vleC5EgCGNnWFUf46dAKgHuFZSDZiany/V3UcUcXmIQztCEm
	iE/eXVJkSZp81RJuxdIVoa0Ny5wo+na110mRbNhdsTqpk6z1JknIUxTV7F6+NMOYxV/l1L83z5v
	7FDCo8V+3Pm97vnBf9UpHLJa6so/UNwLLmhNR7SsCd0JS/ghugsnnY1Yu7Qj+hRYdOGKNFvIj3N
	L4b0I9FJHk+o3zcyKcLjhYkcSOAcn3W33b0/60hS24QJ8rXto6ZBhmvMaCWbmi+a2BDh8bhPewm
	Pab3DPT0Q6lPYF3IM4HKL6qiTJkUodFrYvbdQHoxKD2lgTPTASaacTxx15Dx2i9/yARe9G4h/p5
	qFO7vF9U1FYnlQVnNjmhfiIfCHlsmJGUtT9YOEbyzs7FvsakcJynMxrvC4Wts2IVeMafPFbdkNk
	qMVfc/yIkCjmPuYB40UgG2dX9Q==
X-Received: by 2002:a05:6214:570f:b0:914:4bd3:d984 with SMTP id 6a1803df08f44-924358e78f8mr14935876d6.34.1797378122697;
        Tue, 15 Dec 2026 15:42:02 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:a::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243586fee6sm5791666d6.42.2026.12.15.15.42.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:42:02 -0800 (PST)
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
Subject: [PATCH net-next v3 11/11] selftests: drv-net: tc_flower_police: Test policing with RSS contexts
Date: Tue, 15 Dec 2026 15:41:36 -0800
Message-ID: <20261215234136.574254-12-mohsin.bashr@gmail.com>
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

Containers often get their own RSS context, with an ntuple rule steering
the container address to its queues. Add police_rss_ctx to verify that the
policers of two such containers limit their own traffic at their own rate
once it is steered to their context. The test needs 6 combined channels,
ntuple filters and RSS contexts, and reports an expected failure
otherwise.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index d41b2f7e4a14..da3be64cd672 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -684,6 +684,54 @@ def police_with_ntuple(cfg, ntuple_first):
     ksft_eq(idle, 0, f"Traffic on queues other than 0 and {queue}: {delta}")
 
 
+def police_rss_ctx(cfg):
+    """
+    Check policing of flows steered to RSS contexts: each flow is limited
+    to its own rate and lands on the queues of its context.
+    """
+    _setup_clsact(cfg)
+    _require_ntuple(cfg)
+    _rx_queue_pkts(cfg)
+
+    ehdr = {"header": {"dev-index": cfg.ifindex}}
+    _require_channels(cfg, ehdr, 6)
+
+    # Steer all other traffic to the default queues 0 and 1
+    _set_rss_indir(cfg, ehdr, [0, 1])
+    flows = []
+    for i in range(2):
+        queues = [2 + 2 * i, 3 + 2 * i]
+        try:
+            ctx = cfg.ethnl.rss_create_act(ehdr | {"indir": queues})["context"]
+        except NlError as ex:
+            raise KsftXfailEx("RSS context not created") from ex
+        defer(cfg.ethnl.rss_delete_act, ehdr | {"context": ctx})
+
+        dst = _add_secondary_addr(cfg)
+        _add_ntuple(cfg, f"flow-type udp6 dst-ip {dst} context {ctx}")
+
+        rule = f"protocol ipv6 flower dst_ip {dst}"
+        limit = RATE_MBIT // 2 * (i + 1)
+        flows.append((rule, dst, limit, queues))
+
+    _check_baseline_rate(cfg)
+    for i, (rule, _, limit, _) in enumerate(flows):
+        _add_filter(cfg, rule, _police(limit), pref=10 + i)
+
+    for i, (_, dst, limit, queues) in enumerate(flows):
+        other = flows[1 - i][3]
+        before = _rx_queue_pkts(cfg)
+        got = _iperf3(cfg, dst, OFFERED_MBIT)
+        after = _rx_queue_pkts(cfg)
+        delta = {q: after[q] - before.get(q, 0) for q in after}
+        expected = _expected_pkts(got)
+        _check_rate(got, limit, f"context {i}")
+        ksft_ge(sum(delta.get(q, 0) for q in queues), expected * 0.9,
+                f"Context {i} traffic not on queues {queues}: {delta}")
+        ksft_eq(sum(delta.get(q, 0) for q in other), 0,
+                f"Context {i} traffic on the other context: {delta}")
+
+
 def _link_down(cfg):
     ctl_file_write("/proc/sys/net/ipv6/conf/all/keep_addr_on_down", 1)
     ip(f"link set dev {cfg.ifname} down")
@@ -764,6 +812,7 @@ def main() -> None:
                   police_channels,
                   police_ring_size,
                   police_with_ntuple,
+                  police_rss_ctx,
                   police_link_flap,
                   police_add_while_down],
                  args=(cfg,))
-- 
2.53.1-Meta

