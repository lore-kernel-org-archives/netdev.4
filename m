Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620676;
	b=dJhKNcECzC1Jvh9zykkc4dSgz4aAnhUPsQI998FT2jcd5KNSbSnaYBJRDMX+/KBzV+kE
	 LkAsULXh4cOzBn48xgc1otgDG517JaV5zeyMlmxvBPKmNVO/77ZPbxySPM7m8TrDd4tXA
	 cpKAvca1/nqIJGueJQW4+9NFfopzmG9Op7A08aL2BYOIdrCcF+rlmpwr1ul3lj8Mg6HYF
	 ILEI2q70hB7LIR75n3STCC1D7x4bIUJR7Jh1TMsD/0GFBIq2EZK9Fa9BRSKmnyP6MMbuA
	 l4UNMcd0IPJubk2wVKdHfVgyyjCvnCJcVZ68g7Fpv+rnLlPRKxQWTfffOGqySdxStNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=za8gmA8+PNv3oAOOAj1kkP6GZlROWj8KTM6TKPr0H6w=;
	b=UODfRRmVpeFyFxY5ABXd/9lt3owlvsPCnpSA5ichy1qPaCtMi3rSNClYH3C7Sg3JlblV
	 srUNT48MU0XaEW09VtzDn0hHwspjDyWVnGUxokJi0ACaZDdzQjh0yl2FyRV+iBPuJUQL/
	 CidMwy2OJFy7MtWoB7eueY2ubnvpkGSerLY1DytKsU1N/mt/lM0/avwFaK3z5QHXQvNOh
	 eTESfQif9CVi6lX2uQRdB+pYET6WWGMfpHlGt32zsHQ8Bm6dRmlAtxWwDreDhNvNTqFrw
	 2VRerc/asd+XtdUHy5kfOVqZmy3gC/a9wCacrU3IcRXq9xeDpqWTxPJwdsCP8Mr/M5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HVsJZmpj;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4845606A6A0
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 19:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4845606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HVsJZmpj
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so2645304a12.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797620674; x=1798225474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=za8gmA8+PNv3oAOOAj1kkP6GZlROWj8KTM6TKPr0H6w=;
        b=HVsJZmpjgWSnHu95470P57yBOTNuQEkAtxXS84u+tZ016FWyz7hvuB+LYKfQlaRxzA
         oCiKX+yJIYHQvZj/OoGOsOgqCfysRrHYN80Rh7bJ5yQnUyAByjhJAQnigMYmMYonBLed
         BXHbbFXaEKiyYLnGH6YKKFkdzkyfPoUZJr6HFSWzbyyj5CiZi97s8O+SAL1I9EQlxnqE
         sBoA1YDQ/l1hImQDDeqitoUqP4+QgSq5Vjcj0Gi2aikanx3r9Ct+oagpy5yzA7fAhA1/
         kK0sA+DeNKhwXjZMBbMlJQinA0bdJt7s2QGuFKcp5FJTTZWo8Msrsc3b+syy8FyLYXVD
         N4WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620674; x=1798225474;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=za8gmA8+PNv3oAOOAj1kkP6GZlROWj8KTM6TKPr0H6w=;
        b=K1e2wzq7ZZjaeSpX0pa+RrkAiCd4gnYfGZTKelmFKgK2FzQHM+l6QtxzxqiAkkaDiU
         gG2MByNO1qITM9wXO5ePL8hQRvcnRy7jgYIolllBoBU6VFx/AxvGQ4H3CfUPYOrKNuvW
         TGIYVIIPeW7aqBeDurlFuPSibivP27i8s6NK/tNpylOrGTrqTnIRr8eUwzoIjGdQnDLF
         mqQmZa4PLXKlDG6NP5Ok9o0W54F1szeYRsuvOsI5Z8WUhWurVdGm8Mf3+WfGbuYNYOpd
         6FF3iiOK/U9XZzs1TmoW804aveopDrytYNAu5nCS3v5YrpZ78PIb2NychhQFZylKlTPc
         zONQ==
X-Forwarded-Encrypted: i=1; AL+hErFcD4Myi6NkjjAEgXJ6ULn8GQd8/DwQCyQ3cf+K626BWoyP6vZ3rjUqEZhOYQ/cO5qRtgOebxw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBpZ1DhhCmGi5ZnL3VK9ISbmWQ+NLAeToQ3oRJeP3EQG4gm4xJ
	TQSXNGZws2Vvma0CIh+lf58lFMCwAOHB//LiyXqq7M/n0Ij3boCArA6y
X-Gm-Gg: AZFdTZfZMUjeHzyqOAru1B3M12lDcrGl2Akb/Y6DW/FUzqe4RZLI6MBj543vSlPEvnP
	LdaiNnWHfl10WhUD4JpodkDRX341HF8GR2Wzimr2fCDt1Oa2AzehO7RFAE8EF+00G6peT3mAe83
	JCkV9e6kzW1iNtSjenvzBA4lV1QEgNyKbP7+WCWEybb/p9LrBaftyatKkAxY/M784rKcC2iSClN
	beRsN0s7a0/rgQqZygYFIax481Ku3KePJZFIdfh4YF9L0wqNeS9Arc9tYbO8VBX1iVmhMZHzwSd
	vPodtczB5zEfYH0qXjH0kzzaH8FwqM3Ui0nNy/mYTBsJXq4NZmpdT9b7Tb/wTUHuQEqgWHX3LhL
	7iYPna/+7Hd71T9xsHQqplis/eWrB/rzXaidUFT0a18QXfcFW7k8mRrQY9ksWHnTfHopFi62/Wq
	tKciP5qyqt7lwTon8hnP6PqK7JRB05q9+yGu0Z/1mmWVc/HZs06VEkRs33/pPm2P4AJlaOm4/cn
	sB92mJ17dzV5mlVlHqIyCVFnD0whf7wvXm+Ac52JmQSR6FwVSMCiW7+5RPvYZw2UsXAwz/xhxPJ
	6UObF/ZDENei9hp6hNHAFAvkBmwgGm4ys+vJcBvdwnU3fX8BsBdyZ8sIopWdE5aqP3orcSvuXeJ
	z/ZRkeNSLGHqXFoHI0fRZEGeqP0K0EgmivQUx
X-Received: by 2002:a05:6402:1e88:b0:6b7:d22b:c3ed with SMTP id 4fb4d7f45d1cf-6ccb0133cbemr2015845a12.27.1797620674020;
        Fri, 18 Dec 2026 11:04:34 -0800 (PST)
Received: from maven.tailfd215.ts.net (2e09bc65.bb.online.no. [46.9.188.101])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650e85sm4066146a12.6.2026.12.18.11.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:04:33 -0800 (PST)
From: =?UTF-8?q?Bj=C3=B8rnar=20Snoksrud?= <snoksrud@gmail.com>
To: alexander.duyck@gmail.com
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	horms@kernel.org,
	kernel-team@meta.com,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	tactii@gmail.com,
	willemb@google.com,
	joshwash@google.com,
	hramamurthy@google.com,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [REGRESSION] gve HW-GRO packets dropped when forwarded, since "net: Segment CHECKSUM_UNNECESSARY GSO skbs other than fraglist"
Date: Fri, 18 Dec 2026 20:04:25 +0100
Message-ID: <20261218190426.4108813-1-snoksrud@gmail.com>
X-Mailer: git-send-email 2.48.1
In-Reply-To: <179372577673.49909.11253315483074546903.stgit@ahduyck-xeon-server.home.arpa>
References: <179372577673.49909.11253315483074546903.stgit@ahduyck-xeon-server.home.arpa>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Regression report for
https://patch.msgid.link/179372577673.49909.11253315483074546903.stgit@ahduyck-xeon-server.home.arpa

Since 6.18.66, TCP traffic that a GCE host forwards from its gVNIC (gve)
into a bridge is mostly dropped while hardware GRO is on. Downloads in
guests behind the host stall; the host's own traffic is unaffected.
Reverting fdca4b030c78 ("net: Segment CHECKSUM_UNNECESSARY GSO skbs
other than fraglist"), 90428ca0f2c7 in 6.18.y, on top of 6.18.68 fixes
it.

Setup: one GCE c4-highcpu-2 VM, gve in DQO RDA queue format,
rx-gro-hw on (the default). It booted two kernels built from the same
6.18.68 source and config; the only difference is that the second one
has 90428ca0f2c7 reverted. The host routes into a bridge with an IPv4
address, a veth into a netns is a bridge port, and egress is
MASQUERADEd out eth0. The script below sets this up and downloads a
154 MB file over HTTPS in the netns.

kernel           gro-hw  download         br tx   br drops
6.18.68          on      stalled, 0.4 MB  ~120    14-19
6.18.68          off     1.2-1.9 s        ~38k    0
6.18.68 -revert  on      0.9-1.3 s        ~9.5k   0
6.18.68 -revert  off     0.4-0.6 s        18-33k  0

(download: 154 MB, 90 s limit, two runs each; br: bridge tx_packets
and tx_dropped deltas; -revert: 6.18.68 with only 90428ca0f2c7
reverted)

I have not tried mainline. On our staging hosts, where we first saw
this (c4-highcpu-8, also gve DQO), 6.18.64 was fine and 6.18.68 is not.
There the drops are tx_dropped on the bridge device, with none on the
veth port behind it, and a skb:kfree_skb trace puts them in
validate_xmit_skb with reason NOT_SPECIFIED.

gve's RSC path matches what the patch now resegments:
gve_rx_skb_csum() sets CHECKSUM_UNNECESSARY, and gve_rx_complete_rsc()
sets gso_type SKB_GSO_TCPV4/6 and gso_size but leaves gso_segs at 0.
The commit message says IP forwarding and bridging turn LRO off, but
they leave NETIF_F_GRO_HW on, so these aggregates do reach a forwarding
transmit path. With the revert they pass through the bridge unsegmented,
as before (the lower tx packet count above). I have not worked out why
the software segmentation of them fails, so whether the fix belongs in
gve or in the core I'll leave to you. As a workaround we turn rx-gro-hw
off on these hosts.

#regzbot introduced: 90428ca0f2c7

Reproducer (run as root on a gve host; eth0 is the gve uplink):

#!/usr/bin/env bash
# Usage: repro.sh [URL]   (root; eth0 is the gve uplink)
set -uo pipefail
URL=${1:-https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.tar.xz}
HOST=$(echo "$URL" | sed -E 's#https://([^/]+)/.*#\1#')
NAT="-s 10.99.0.0/30 -o eth0 -j MASQUERADE"
cleanup() {
  ip netns del gvr 2>/dev/null
  ip link del br-gvr 2>/dev/null
  iptables -w -t nat -D POSTROUTING $NAT 2>/dev/null
  iptables -w -D FORWARD -i br-gvr -j ACCEPT 2>/dev/null
  iptables -w -D FORWARD -o br-gvr -j ACCEPT 2>/dev/null
}
cleanup
sysctl -qw net.ipv4.ip_forward=1
ip link add br-gvr type bridge
ip addr add 10.99.0.1/30 dev br-gvr
ip link set br-gvr up
ip netns add gvr
ip link add vh-gvr type veth peer name vg netns gvr
ip link set vh-gvr master br-gvr up
ip -n gvr addr add 10.99.0.2/30 dev vg
ip -n gvr link set vg up
ip -n gvr link set lo up
ip -n gvr route add default via 10.99.0.1
iptables -w -t nat -A POSTROUTING $NAT
iptables -w -I FORWARD 1 -i br-gvr -j ACCEPT
iptables -w -I FORWARD 1 -o br-gvr -j ACCEPT
IP=$(getent ahostsv4 "$HOST" | awk 'NR==1{print $1}')
S=/sys/class/net/br-gvr/statistics
d0=$(cat $S/tx_dropped); p0=$(cat $S/tx_packets)
FMT='%{http_code} bytes=%{size_download} secs=%{time_total}'
res=$(ip netns exec gvr curl -s -o /dev/null --max-time 90 \
        --resolve "$HOST:443:$IP" -w "$FMT" "$URL" \
      || echo "curl-exit=$?")
d1=$(cat $S/tx_dropped); p1=$(cat $S/tx_packets)
gro=$(ethtool -k eth0 | awk '/^rx-gro-hw/{print $2}')
echo "kernel=$(uname -r) rx-gro-hw=$gro $res"
echo "bridge_tx=$((p1-p0)) bridge_tx_dropped=$((d1-d0))"
cleanup

Thanks,
Bjørnar
