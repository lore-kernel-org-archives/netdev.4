Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796164744;
	b=wMl3qjH971K5q3xLkWwxFMNltd8TJPwLuKFaM2cvw4Jn0PNki90JYXf6iBubvo5eQrtv
	 saDuZByPMaLkiuI+ghAlpwSMnVDmRvTcCcWtVtUR2rhF4jVlJYNJP1OO2hGN2jqPQuko2
	 l+45KHoGBNi/pTRGQ68x+1iFIovQUTrN9wZYxRhPqg5g5mhH5xQI55/YxmddqpLjGUdJO
	 SBHBb7M5tFxZUXsoYM7mw9j8FG8HmvFPNg4w01IZggpfhJBXacBXWrQql2FancJ5Crce7
	 eHznT3LsTb6fcinD5Sx+6KnhD2h69GIBdCQuSg6/a7Ay0/LONs+Z//cdTeb/iH5FO0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=CKNSPMG8dZVnsUqOsoUs6HRwqRXCQWwXX2xZxgUnFZs=;
	b=cPErwPZkXuZg2KefUbAytsnx/KBI2R5w2DMkb964JG/+ZsVMK8SihvtMQLNbjvMtlxBl
	 cjBZV8ANwnXgv4kyUEuDgeKqhrTUib/43SKWe9kN149HhR7wYUp1smGqElQxmNO7LU7WC
	 0/6AAnp3d3d2tOFejLA150DxGtNitUNZ0NM1Ze0U0cI70r8WKd3OJMEl/y6uOQIZfKoAA
	 1npG9H7HRywfayvlXkEM4KmDpblqrozeC5v69u8nhFUqkj+e+n4yPVkx/1GzA9aPu8Pp1
	 X/vNi9l+D/GS6MjgbC/n+hurSXSRqRHu1r9hj9FhwbcK3quO5Geh4JREiJBOalJZLvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nw3l4L8f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B95606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 22:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3B95606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nw3l4L8f
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bc0eb8c77dso3242516a12.3
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 14:39:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796164742; cv=none;
        d=google.com; s=arc-20260327;
        b=SsD0SfOYAtMXaFp4OFStxzHkmUttHpkgCAqpayqG1ru20rBhmU2nblYhhqKKldzerW
         s7W+OAIFOTtyAdttmiOd3XtGmc1QCHM3bizdUYnw5KA8COfYtZYTDck9yXtzr/BOfX2y
         rfIE1pvEvxNL4OQ0AzDmufsLLaYiDqxKKav+TA1nPyebV900fOrXT1h6D13SyNr8oJhy
         WzP++B4iAc5/z3uRKostNnPZRGQ3FmNbwp13JBo39jMDXkDPVhHla/rt++bcXM4tEzbN
         JksqQS/j4blFrQR8T8XpkZAJXRTm/ekfJW73sGBNjUqSaG2/ouw31TRH9bdLfExDJl/k
         aXnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=CKNSPMG8dZVnsUqOsoUs6HRwqRXCQWwXX2xZxgUnFZs=;
        fh=sdhder0CaPbqecIw5q/NWmSuePybDrT42mNrCNCEqVQ=;
        b=e/D3ImJeRiMNXMYCmETA4qh+Zpto0vOFXqp2Di2LwufYSo7AJrRf+B8VSFtZD2iC4J
         ULs7AKBa9Q2BMNgb0S5OJYGCNQwZR5KR0rrQ78sVHlZUtPR1918DeN86vv9rRMkh6wRw
         DlNfRd1u/a4zddybcwcEF11dbhZBWHbkVOdjJZCPlJ88TojyuyIZOJ1qvc6gVWH57+jO
         IG5su1517gKAf4mdCKXHKyMWLf6nO22UnK38bwHL5itA8QGtt4lTn0dY5UVb04GpGukN
         p8wN+X0qeeEQ894ikYJPLszs6S3MxjHEGppO0a7l9SJNDqU3S0z+Z4PQshnYLRinVE+n
         aeSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796164742; x=1796769542; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CKNSPMG8dZVnsUqOsoUs6HRwqRXCQWwXX2xZxgUnFZs=;
        b=nw3l4L8fL11+HOSnIWAxn/nKzepsZdJbiMLIoAs0F46I7zJLdJwYCuw5dz5BZBEC9d
         X+Gq6+rNruUcQFMluJdu2hW+YYUqMUn/NYXTNz+qcXRnzFeaCFEzN2D4p4zjAgdjgNCe
         2mDnIMAqi2+br3hiN3c6uttE8ClpDuAcl/LdwuuDH4Ih/GrX8fWIf4WE2iIZ8bMGaYX0
         lwFeqwZa1enUL6babxt/2zAweKI7HYM1wsdeYrpO7X87ELxn1zlEtnfs9Xw0N8y+FByb
         OInbk9j+sbun3CIx1bGZsujp/4Ef5gF3SZMYW0YvdK/4iqmab/DMX27GQG1jEE6v3Few
         sn3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796164742; x=1796769542;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CKNSPMG8dZVnsUqOsoUs6HRwqRXCQWwXX2xZxgUnFZs=;
        b=Uwfk2f4KWMJg82nbAnFLvY8fPhvSZYLihMJMS/vcUVIiMtPuGnRAiYYv9sYrvPP0gi
         WH9tN4WsZvUWTq8ExkCSlgmGw95IpY/Nnz3t00h9E7Tih1+2ksXB7EAZbGKsdjlO6Bc7
         T5Dhnb/HK4F8UUzXFqxcjFma6LXnmkPixKIuzASSjhQd4Ye+7d3Xh/f9VazADTMkQxKW
         1j8lgirkBEaMSjy896MtqbgXChL2Uy5scermVNHbulnFUfPY3PsKWzm4AbDGKgwlJkjn
         tPFWk0vqu+8RZsTMS0alptGEWGIgSqXdQ73ZmEzAkRTL+YXLTqy5Hc+ggZ070GqPKjKf
         XVKA==
X-Gm-Message-State: APuU4Z9RCGYof5v1CPHXvyc8sLnMUaCkQSpPMJC0Y1vgh8G2RIWDKAb4
	JtLDhJ6BYcBX4JmtM86v3E+UkbV0R5/vONs1RRB7Wgk+scWxNVTzCIEIyqhAtfYywjCdE4i0rzn
	YEIHqlB5jJbi/7DuZ22GpanKFnAa7kn3BKnBG
X-Gm-Gg: AZFdTZe2IWsUV5UnZ059SvSTs6ygLYl8L9TK6sa/7u9/WvfNMovPltU77vl9M9tUK15
	KTPcT9TcW1MQonwN+rvZTm3Q32QQCAMeRX9HqgIhmQBC7YaAAT/+kq/vOPCLabE8mexj3ZlrkHU
	TMzc5GooJ8Trqb2EaAO1GxBbEY/BBMBs0LIrcWWhsjB9ZXqNsOWfUWD1bi8Qc002UY1+UaXzFi/
	pvy8Zgsr/+iMz32Gwj9x8vpSD+iz8fifSrmPkNcpeY4Af4+q9Obc65k55sJDCruOLD8mAkjArDN
	qJms0+Ld9fb+2UFiAKub9cZ2E5hLdFOfPqYriClZKR+EPzMffzn4S4JrK4Z1tV+sdNzAs2UPRLe
	NcYKj0ekPHfFgg1K/kz/DIyTXd0ca0jFjGWk4+lsjgu4RxV14OUa31TSZsMVUW/wUn8UEA8lBqp
	2df+tE//H9TYGy+T5imKJy8fEj4SQQOclUdXMxT05p1NwNhYUH36SH4mLPbjF2VnGzJ6/wzw==
X-Received: by 2002:a05:6402:51cd:b0:6ba:3a5f:ab13 with SMTP id
 4fb4d7f45d1cf-6ba3a5fad1fmr25525224a12.7.1796164742219; Tue, 01 Dec 2026
 14:39:02 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 14:39:01 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: aviral srivastava <aviralyash27@gmail.com>
Date: Tue, 1 Dec 2026 14:39:01 -0800
X-Gm-Features: Aa3M54o3xPhBe9iyzOiWlkZEqjB3es8CcIdylK_xL8fbXzP6tDCwv1gNz-9HgBk
Message-ID: <CAPPYDrArg6UbAhqxqPJ--di4DK2aDmmNkeQzY-99rHv+pBFxFA@mail.gmail.com>
Subject: [PATCH net v3] udp: gro: do not match tunnel-processed and plain packets
To: netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	aviralyash27@gmail.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

udp_gro_receive_segment() matches an incoming UDP packet against the
held packets using udp_hdr(p), while every other GRO layer compares at
p->data + off. When an inner network header was parsed for p (vxlan,
geneve, or IPIP/SIT/GRE carried over FOU/GUE), the transport header of
p points at the inner L4 header. The port check then compares the ports
of an incoming plain UDP datagram with the inner TCP/UDP ports of the
tunnelled flow, and on a match the datagram is handled as the next
segment of that flow.

This needs both packets in the same GRO bucket with the same outer
addresses (no RX hash, or an equal one), a UDP tunnel GRO socket on the
receiver, and a UDP_GRO socket on the port, rx-udp-gro-forwarding or
rx-gro-list. Plain and tunnelled TCP cannot meet this way, their outer
IP protocols differ.

Since commit e20cf8d3f1f7 ("udp: implement GRO for plain UDP sockets.")
the datagram can be merged into the tunnelled aggregate. On v6.6.162 a
plain datagram with ordinary outer header values (same TTL, TOS and DF
as the vxlan packet) is appended to the inner TCP segment and never
reaches the UDP socket.

Since commit 4b0ebbca3e16 ("net: gro: move L3 flush checks to
tcp_gro_receive and udp_gro_receive_segment")
gro_receive_network_flush() also derives the network header of the
incoming skb from p's offsets (outer network header to inner transport
header: 70 bytes for vxlan over IPv4, more with larger inner headers)
and reads before the incoming skb's network header, out of bounds on
skbs with small headroom:

  BUG: KASAN: slab-out-of-bounds in __gro_receive_network_flush
  Read of size 1 ...
   udp_gro_receive <- udp4_gro_receive <- inet_gro_receive <- dev_gro_receive

The merge then depends on the bytes read there. When it happens with
rx-gro-list and forwarding, the datagram is forwarded as part of the
inner flow's aggregate, so netfilter rules matching the datagram itself
are not applied to it. Without a merge, the wrong comparison still
flushes the tunnelled flow on every such datagram.

When udp_gro_receive_segment() runs, NAPI_GRO_CB()->encap_mark is set
only if an inner network header was parsed for the packet, which is
also the only case where the transport header is past the first UDP
header. FOU and GUE clear encap_mark, but when they carry an L4
protocol directly the transport header and network offsets still
describe the outer headers, the same layer as for plain UDP; when they
carry IPIP, SIT or GRE the inner handler sets it again. Skip held
packets whose encap_mark differs from the incoming packet: both are 0
or both are 1 within one flow, so legitimate aggregation is unchanged.

Found by an AI code review agent (Claude) reviewing the UDP GRO code.
Confirmed with reproducers on unmodified kernels (arm64 QEMU with
KASAN, network namespaces over veth), and the fix was tested there:
- torvalds/master 4843f6873f7c, vxlan, geneve, and FOU/GUE carrying
  IPIP, SIT, GRE and vxlan: KASAN reports on every run before, none
  after; forced merge of 98% of the datagrams before, none after.
- v6.6.162 with this change backported, vxlan and geneve: 2000 of 2000
  datagrams merged before, none after; no KASAN report either way.
- Plain UDP GRO, UDP and TCP in vxlan, UDP in geneve and UDP in
  FOU/GUE + IPIP/GRE still aggregate.
Not tested: x86_64, real NICs, vxlan-gpe.

Fixes: e20cf8d3f1f7 ("udp: implement GRO for plain UDP sockets.")
Fixes: 4b0ebbca3e16 ("net: gro: move L3 flush checks to
tcp_gro_receive and udp_gro_receive_segment")
Cc: stable@vger.kernel.org
Signed-off-by: Aviral Srivastava <aviralyash27@gmail.com>
---

Notes:
    v3:
    - Condense the encap_mark comment to one line, per review.
      No functional changes.
    v2:
    - Add Fixes: e20cf8d3f1f7 and Cc: stable. The merge without the
      out-of-bounds read is reproduced on v6.6.162 (Sashiko).
    - Reword the comment and changelog on what encap_mark means with
      FOU/GUE. No functional change: FOU/GUE carrying L4 directly keep the
      transport header at the outer UDP header (Sashiko).
    - Changelog: state the preconditions, correct the netfilter sentence
      (the hooks see the aggregate, not the datagram), move discovery and
      testing into the changelog, add geneve, FOU/GUE and v6.6 results.
    - v1 reported "28 and 29" KASAN reports; that was the dmesg ring
      limit. The console logs of those runs hold 1023 and 308 reports.
    v1: https://lore.kernel.org/netdev/20261122183951.73210-1-aviralyash27@gmail.com/

    The analysis, reproducers, fix and changelog were drafted with an LLM
    coding assistant (Claude). I reviewed them before sending. Reproducers
    and logs are available on request.

 net/ipv4/udp_offload.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
index b77ae2f00c62..a9368a6abde2 100644
--- a/net/ipv4/udp_offload.c
+++ b/net/ipv4/udp_offload.c
@@ -723,6 +723,12 @@ static struct sk_buff
*udp_gro_receive_segment(struct list_head *head,
 		if (!NAPI_GRO_CB(p)->same_flow)
 			continue;

+		/* Do not merge packets with different encapsulation states. */
+		if (NAPI_GRO_CB(p)->encap_mark != NAPI_GRO_CB(skb)->encap_mark) {
+			NAPI_GRO_CB(p)->same_flow = 0;
+			continue;
+		}
+
 		uh2 = udp_hdr(p);

 		/* Match ports only, as csum is always non zero */
-- 
2.55.0
