Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797624342;
	b=jO070kCM0jgrCP5QM2SdEaqKfkg2LjaeW46r+9SWHUq5gi8QxvxuSort0Zip8epAo7XF
	 6H6DVUAfyfQ1pElgrattiPAiRlBBN2/f0eN++8rgMFWLM0pYz7XE/sgZsfGusBa7cWRfZ
	 hNAldo1bKcS+OIwXuQYQCC7zAiBplewBAupZ3HUx3Rl2oSBLZOo7gTbmt8XDpXzF+Vhjh
	 e/X243ItOkaKAGzIU0aPInNWDR/QA5Erjh70fsGlKRv/MLcAywufU11GeWI7uWFLzK8Ot
	 4yvt3kzTtcryU/iLLBvruQTCYr8BKdcmdYyY7ekQfOC1jGUIkMWPYHxXsX28ezI+daw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Yrn/d6XxMk/buBbrtMvtWPwM4+Z0y7IKHOb6tj6Hmfs=;
	b=fD4yLXYHA4BxVKZYsgVey/EywRirDURA2tJ2Wa49i4ZQgAmHY++xYXj5X84U8WccIcxY
	 weKY/BLXJ3IKlqxkAeTkMBcUh6eSagruNPnekIYEsyIQUAaCngc4HtOfONdrq4Jd7ARtQ
	 hO46f47bPu/8YRwlTlHz8lyk0RB0NtxmYShfJ28cM+XZYECCTSRmxKC55VIw6xjyPkmRf
	 n4r148+qh2OO9qDEjsbj9nemOd/O87D7bZRN1HFgT0y95lhFCQGwLClBp1jWfIBJ0Ahzy
	 tBGONeWGjv8Lo4Nq8Y7WxNy8PhuBCPwgphUnxFvT+iv4LIgGxW/Kjzvqh+TZqAkTiiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WAClRmWZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06CA8606A32F
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06CA8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WAClRmWZ
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so2723161a12.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 12:05:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797624340; cv=none;
        d=google.com; s=arc-20260327;
        b=TiOmKILEDGNRq/jllFi/12gsCZ8UpxfJs+mmVOUTHW/cdytTe592Rck+SYYiwtA9BJ
         FPVxSQzf8nTBAG3TAflWEkTk2zZEeEYnqWyt7+kZFahc4W+LAQZI4LZT3KhQpkfvJUJ4
         GNGzRCVOLWUU4ysqHOWALtsVkaPY8OUf2iqlWEuVEhvQtG1/OjnPtkpiZ042IyR0WeMt
         5AgVccyJlBZBEtGn71naAsH+ehXFKo7Mrnb1Mjz09x9/vSuLdN6WLEdtLXEFvpZuRzSJ
         8ElWD/REFv60li6Egmha2N/d5/tjP4+YmXZJ8Ozfl+YOJW0G4Zb3iRz1tZ1r/p5y2PzP
         uzQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Yrn/d6XxMk/buBbrtMvtWPwM4+Z0y7IKHOb6tj6Hmfs=;
        fh=cvtmB4Xen753CyZCN4l9eu/6kASq8fIeXqxWeuxsXMk=;
        b=BN8JiYKqU6I0VdlAFpTGGy81z1758PRUWNLBqD4YxNsi+VYkFVp4FPMCFFJZ+r89Gq
         yl/2Q2bkGq5LJIrgVhgMyORlncc26ZQoPh5Joc3C3/DNoFQFZySyHSU2ad1RrvoMYGBL
         yeuGhZaVCbztZc4BOgapOvf0Bvd7J+72cUv4nv+gTaBOp+/P6r2KF9v+6ZFHVoYslCSW
         FkccJdb8tXoCXKkSKsDe/a64vA+HNNp8OfmsGCZT0TjOCf5o/h+ejD22HJzVlYZpveDW
         199Sd1cNyh4Ln6+S0gQP/Wrktq8lX11Sjrob1fnSoQl+BbdnIYXHOw8j/SWHGQ2HWEW7
         LxKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797624340; x=1798229140; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yrn/d6XxMk/buBbrtMvtWPwM4+Z0y7IKHOb6tj6Hmfs=;
        b=WAClRmWZ2YcoxAB5kgTnbT3U6TVIRD9ORcyk7ClB3rC+LZCNfBKtaKzzLucGEjoNeb
         9bjmCyaG0FavIR3ARUuBIh1AGJ4W6NF0F0WpQUr5YQR5YS9j74jVXuIEOeuGEiyZjQCs
         PL+7IQ/9eHPWztCueU9jqSF1uZ7RNl4Z2ZiC2t7Y8/DaEjocT+WcEAfcOsH7sjci2/Fr
         KViE0WfZNfhFgNJbW4G8fMgck9J67LL7VtZ3P1v+uRTf3DYm3FK/mz1IL8hAvZp9IrU9
         R0rgPo6PbnhrVltFxguv7JbJSeZE9doJd5o4d+aeBzAXV1H3S6fmROx2UgZ+aDTSOfkD
         4z1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624340; x=1798229140;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yrn/d6XxMk/buBbrtMvtWPwM4+Z0y7IKHOb6tj6Hmfs=;
        b=u0kZQMu5HIxO9XB1+VY6k1r7+zQV8m6tmswLGPstk+wmlL8YykhLlK4kpRu5S1wct1
         /9GsBo46qN/HzI8WmRiyXoOv9DEpRb8ZmAM8KaLYMO5KmKix6fz7lM7Uu4mcYnGl6FI2
         0vXrwgTdXWN4xg44ANRzsMKRZorUkOLkbYrHJuu1UVQYohF88utvq+N8n4FrmTa8ZDfN
         q4J/UmKCxYJ6ixc0Zt0Q8WZK3qjE1vau6fEj1J6EY5sMNGVykdKUjRnCKRYckusVIraF
         YGHHFzuBni+8QhuqCylgGX6DAvpZJgrTEZX323bVXrL9l3gXWHSh1i/UNQSuKkphGFkH
         Iuaw==
X-Forwarded-Encrypted: i=1; AL+hErF3DadWN1Owsc2+bQuSA6yDoAyWuTUm6qa2gKNxMU4pI263O5NYJXinyHXMVKORfd+oFZGq3pw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFd446X7IvwaLdNItVyCnxbViiimopCXPasqLIDrQ0ANqGfRLos
	ajwPlBQbGweMeHGt/4K+5XHfF3GIfzT5KUt1rkjqkTKRlMR67MQth6Q6RkHba41gfCaCt8wcpeJ
	8S+OBL2r8qi7wdBzj7WE7+lcoBMs9BLf63lLKrA/X
X-Gm-Gg: AZFdTZe0pYgWKoae6MYMfSAjXY57UYtFivjP33A4wgo062nMZtlisIBYUewkVUgKM0P
	BzcQcSIgMEKmpLsO7Co5vH+yKtPyU3njDfKsRCtvitmdDkyaTgzKapOXXLxXUtNjXKH/c4zbLYR
	XhO+ljEZN0j8vxnJGsP2fDYKvaeJScVgItqR4+Dxymx9vPWFvif4PQUVfCqxM7Gv5MI02BTH5uU
	AF+RAi1kUZy5Req+DZCOPC7vg8ruqEOMzCLI9/qwEGpEPq2abApJ4sFNM7QG2S110wIzas3xnXC
	9D0T169rz2FZFqIQq8bia4v60qnGO+5DvgE28D7Vkspj6jmc140wZrBIQpJX2fyY6iAAabM5P7p
	uwkBjhGglzCLmYG0URbaEJhFdKfMVRRjncnfINbUilPCot2TdBiv0ht/nNwJd95nmlmqd0FiuRd
	+Lwis7KZzgDIMJ
X-Received: by 2002:a05:6402:d0e:b0:6bc:5423:2976 with SMTP id
 4fb4d7f45d1cf-6ccac9c313amr2164666a12.2.1797624339824; Fri, 18 Dec 2026
 12:05:39 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179372577673.49909.11253315483074546903.stgit@ahduyck-xeon-server.home.arpa>
 <20261218190426.4108813-1-snoksrud@gmail.com>
In-Reply-To: <20261218190426.4108813-1-snoksrud@gmail.com>
From: Ankit Garg <nktgrg@google.com>
Date: Fri, 18 Dec 2026 12:05:27 -0800
X-Gm-Features: Aa3M54p1M-OjBTm78S2slJPww7z2H1Dc_VwEUt8pxeNLgM1U0RXlNe51Sw2jTcE
Message-ID: <CAJcM6BHHY_V150tCMuvzKYqPFR4oSk0aVRjvZMCB3nopVgJG3w@mail.gmail.com>
Subject: Re: [REGRESSION] gve HW-GRO packets dropped when forwarded, since
 "net: Segment CHECKSUM_UNNECESSARY GSO skbs other than fraglist"
To: =?UTF-8?Q?Bj=C3=B8rnar_Snoksrud?= <snoksrud@gmail.com>
Cc: alexander.duyck@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@google.com, horms@kernel.org, kernel-team@meta.com, kuba@kernel.org, 
	netdev@vger.kernel.org, pabeni@redhat.com, tactii@gmail.com, 
	willemb@google.com, joshwash@google.com, hramamurthy@google.com, 
	regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 11:04=E2=80=AFAM Bj=C3=B8rnar Snoksrud <snoksrud@gm=
ail.com> wrote:
>
> Hi,
>
> Regression report for
> https://patch.msgid.link/179372577673.49909.11253315483074546903.stgit@ah=
duyck-xeon-server.home.arpa
>
> Since 6.18.66, TCP traffic that a GCE host forwards from its gVNIC (gve)
> into a bridge is mostly dropped while hardware GRO is on. Downloads in
> guests behind the host stall; the host's own traffic is unaffected.
> Reverting fdca4b030c78 ("net: Segment CHECKSUM_UNNECESSARY GSO skbs
> other than fraglist"), 90428ca0f2c7 in 6.18.y, on top of 6.18.68 fixes
> it.
>
> Setup: one GCE c4-highcpu-2 VM, gve in DQO RDA queue format,
> rx-gro-hw on (the default). It booted two kernels built from the same
> 6.18.68 source and config; the only difference is that the second one
> has 90428ca0f2c7 reverted. The host routes into a bridge with an IPv4
> address, a veth into a netns is a bridge port, and egress is
> MASQUERADEd out eth0. The script below sets this up and downloads a
> 154 MB file over HTTPS in the netns.
>
> kernel           gro-hw  download         br tx   br drops
> 6.18.68          on      stalled, 0.4 MB  ~120    14-19
> 6.18.68          off     1.2-1.9 s        ~38k    0
> 6.18.68 -revert  on      0.9-1.3 s        ~9.5k   0
> 6.18.68 -revert  off     0.4-0.6 s        18-33k  0
>
> (download: 154 MB, 90 s limit, two runs each; br: bridge tx_packets
> and tx_dropped deltas; -revert: 6.18.68 with only 90428ca0f2c7
> reverted)
>
> I have not tried mainline. On our staging hosts, where we first saw
> this (c4-highcpu-8, also gve DQO), 6.18.64 was fine and 6.18.68 is not.
> There the drops are tx_dropped on the bridge device, with none on the
> veth port behind it, and a skb:kfree_skb trace puts them in
> validate_xmit_skb with reason NOT_SPECIFIED.
>
> gve's RSC path matches what the patch now resegments:
> gve_rx_skb_csum() sets CHECKSUM_UNNECESSARY, and gve_rx_complete_rsc()
> sets gso_type SKB_GSO_TCPV4/6 and gso_size but leaves gso_segs at 0.
> The commit message says IP forwarding and bridging turn LRO off, but
> they leave NETIF_F_GRO_HW on, so these aggregates do reach a forwarding
> transmit path. With the revert they pass through the bridge unsegmented,
> as before (the lower tx packet count above). I have not worked out why
> the software segmentation of them fails, so whether the fix belongs in
> gve or in the core I'll leave to you. As a workaround we turn rx-gro-hw
> off on these hosts.
>

Hi Bj=C3=B8rnar,

This is a gve bug; fdca4b030c78 only exposed it. gve set gso_size on
every RSC completion, including single-segment packets. Those used to
pass through validate_xmit_skb() untouched; now they are sent to
tcp_gso_segment(), which returns -EINVAL when skb->len <=3D mss and causes
them to be dropped.

The fix is commit bda3c8381653 ("gve: fix checksum state and gso_segs of
HW-GRO packets"):
  https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit=
/?id=3Dbda3c8381653343f1b94d26853f531f30b3ddfc9

Sasha and Greg have queued it for 6.18.y, so it should land in stable
shortly. Until then, keeping rx-gro-hw off is the right workaround.

#regzbot fix: bda3c8381653

Thanks,
Ankit


> #regzbot introduced: 90428ca0f2c7
>
> Reproducer (run as root on a gve host; eth0 is the gve uplink):
>
> #!/usr/bin/env bash
> # Usage: repro.sh [URL]   (root; eth0 is the gve uplink)
> set -uo pipefail
> URL=3D${1:-https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.tar.xz=
}
> HOST=3D$(echo "$URL" | sed -E 's#https://([^/]+)/.*#\1#')
> NAT=3D"-s 10.99.0.0/30 -o eth0 -j MASQUERADE"
> cleanup() {
>   ip netns del gvr 2>/dev/null
>   ip link del br-gvr 2>/dev/null
>   iptables -w -t nat -D POSTROUTING $NAT 2>/dev/null
>   iptables -w -D FORWARD -i br-gvr -j ACCEPT 2>/dev/null
>   iptables -w -D FORWARD -o br-gvr -j ACCEPT 2>/dev/null
> }
> cleanup
> sysctl -qw net.ipv4.ip_forward=3D1
> ip link add br-gvr type bridge
> ip addr add 10.99.0.1/30 dev br-gvr
> ip link set br-gvr up
> ip netns add gvr
> ip link add vh-gvr type veth peer name vg netns gvr
> ip link set vh-gvr master br-gvr up
> ip -n gvr addr add 10.99.0.2/30 dev vg
> ip -n gvr link set vg up
> ip -n gvr link set lo up
> ip -n gvr route add default via 10.99.0.1
> iptables -w -t nat -A POSTROUTING $NAT
> iptables -w -I FORWARD 1 -i br-gvr -j ACCEPT
> iptables -w -I FORWARD 1 -o br-gvr -j ACCEPT
> IP=3D$(getent ahostsv4 "$HOST" | awk 'NR=3D=3D1{print $1}')
> S=3D/sys/class/net/br-gvr/statistics
> d0=3D$(cat $S/tx_dropped); p0=3D$(cat $S/tx_packets)
> FMT=3D'%{http_code} bytes=3D%{size_download} secs=3D%{time_total}'
> res=3D$(ip netns exec gvr curl -s -o /dev/null --max-time 90 \
>         --resolve "$HOST:443:$IP" -w "$FMT" "$URL" \
>       || echo "curl-exit=3D$?")
> d1=3D$(cat $S/tx_dropped); p1=3D$(cat $S/tx_packets)
> gro=3D$(ethtool -k eth0 | awk '/^rx-gro-hw/{print $2}')
> echo "kernel=3D$(uname -r) rx-gro-hw=3D$gro $res"
> echo "bridge_tx=3D$((p1-p0)) bridge_tx_dropped=3D$((d1-d0))"
> cleanup
>
> Thanks,
> Bj=C3=B8rnar
>
