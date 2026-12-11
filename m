Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990103;
	b=Ec6wVRf/+eDF9aci2CG4XhG0IgAe9rhDG85FHkKGN/Hpg5/CJTx9wzjMkpto4la0hGGg
	 a16NvOJ9Ro/QEzttkQcQxzBMHJlYJQ0oZWXIroVXzRY5Mjazkx8tUnSKbB6apiO1VZyye
	 3Kxje6SCREkx3cBFTLUsalImn0bqwjoF5VY0leZ/un5dXGQQgjfS23BXjIDs2vATR9SCP
	 vFFkj7ZFwisXVlaCAd8+ennppMqpfjpcZl4W0Yv444BtLhVCs/s9nRrg0x+biBYeoaOyG
	 zIMt8JrCHf8hn2PmA17FX1w9WzgZ6A5wdNtLNdZjU0s+MKFVsimW1UY82wk7LkI2n2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SaqljE/KcKeZk3RDyxYvsPCN2VCwPr91pWEHdx5dDi0=;
	b=jVD18bHo4XK/ktkNMfsm+7aOM3OXtWzxujLmn3kFrHPohhV2QdCMVOVCXP0J/hN6jBWq
	 MM95FcUj0pcm4OWUf+VYVzh6enAay7Epc0vR/3uJ/xvpd6/n3d98G1cRt+w+OWipIqjOw
	 QhriYr8a+yQCgzCgYUxxSbwa/3+9u63QSW8lBasEFTPzGfYVUIaNOBS5T/8jxz21HwMTC
	 AsNfwBH2MNVjLzeiAF98/E1AqbCrF8s8RV/MS8uOSpZmLeI/DsiZwaVdUbqshWBR1k41I
	 mnwPKKODYW3s2GJ8XfczEiU6poBkW3Doeri1Btoy7QleVmkA52ZdKym0v7pLjBQIYwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BFQdc36c;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CADD0606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CADD0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BFQdc36c
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so270533b3a.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 03:55:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990102; x=1797594902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SaqljE/KcKeZk3RDyxYvsPCN2VCwPr91pWEHdx5dDi0=;
        b=BFQdc36cbs0pi+clJI9vCazNzzvPlphsVDxvOgSwBlSzo6QL7PXuGEeqVvpT4/NrhX
         1ptKEcXB3QOBciV9dTB3qmiwNRZtq7N61muuAchA6WHNHpSClHqc5THtkLgdi+IIIrj2
         vyxRqL6u0FdZYrrhnf+fPtsJFV6Amug4+OVTd96VAYS0YFtjt11GCwHVHSL5LnjSSqIC
         mW/NqIieImqEuNTB38hKHlUOxHfaTzL9rHjzquzT2PKTPJ6RPJSXNihw03fOBYH4KeTL
         e8jiKWiw/fhdC1WmMbfu4taCa6ioBkFpycliQg9m61ZYi6htXdoFnGivb972lJlBwmbS
         zg1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990102; x=1797594902;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SaqljE/KcKeZk3RDyxYvsPCN2VCwPr91pWEHdx5dDi0=;
        b=QmLjX1LwORnDzzJLjpZ9n2oQdbbJ8kRA5ebw2I4/PcJKSRJpqPgFLmMpB3MAaBkmZe
         Cek2jGa+3k/Xd2aXBS5BwNweRtDmfBKF/AQ/ethfHnvZ77P2k+43RRktNPjnuBJryYOf
         ROofdm4GWYmSYwjflwRqTrsyUslChVvudXvYI6P1XyGbT542ZNruinlX3/Bs+5IQN4Le
         8NSw9yJgZRJQsK2rL89oeT3CKM0hGgvOJSWGwmrPjAD80+ryB5veNQ5iKf6Bz2z9q7Ly
         3M/mDVptUajG8dQ6AH4ciAk7exnQVdrfYkA3HzyzU33rS29Lbcmg5E4dWxulb14CYWLX
         Srxg==
X-Gm-Message-State: AB4q+uGB/LFP2AXR6ko9hC8PR67rNiJN7HyuIk4e8zG0dBijze0uthE/
	8oc4Pku1IG4VP6UxfyW4zSqbLM3wtbK174JoiAttCUuC1RPSqkLJsyVrBZjsaYs=
X-Gm-Gg: AZFdTZdlPYY9Wg0sWIeVXhtkP6/pwyKBnUTl/jkmG5LeAdrrf01cBn4Y84bdFGArhdS
	dc4Xz5TU1LsFxj84+ObJB8fZPwt1u1ha3OLCG4Jxe+fCgWQ5wz0QlVNVk+qlNT9dYsNWyIg+IPF
	nz1ujjfwml2pRjTaZo3OS3iZ3AMa7gpjg81Sbo47qv8n7848RoOK9raTlT1YJodzg8zaPnYhdf7
	oyJlWW0Gqt803+CKgEyK405ulhtrVB/sLRvDFTeHDzTUEuPqyW3+PvYBA1pPxg6gnzQv5iWMhF/
	ySk6iT5OkLFwYfR4K1zZErLHENNmWcIqhl+UsMj3j8afaetE3YLY6A/DkHKip7YE5gBFLNxFPh9
	dP5FwGjbfdnTP3Wxu3vntdKeNYhZqohM0aURFsTB+DwvO5LimZCx20X+bKeUD8ztyOY3tINlrb6
	2Hv+1srJbZteBKhXO7dFopMx68dVg0slO412H85OmochbzxR5mJPzgbEWuQUolZEgrDthKt9p88
	EmvHwY+Anqtd1/a6jL+HWBspggODP582jvkAeN3pGosWA2Uf7FxqH+05YnYgXKTkxA+KPU4SCLx
	PSuxatkZhHLuEbi2kNHIQPHoEKA2QMo60tjxwBKJAKS7AQmsVfHwUdcRSCt87Q4ajL01ew9kd7O
	5/KLHUso72TzY
X-Received: by 2002:a05:6a00:909f:b0:8e2:80ca:5336 with SMTP id d2e1a72fcca58-8e7c7bba6d7mr2371085b3a.34.1796990102045;
        Fri, 11 Dec 2026 03:55:02 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a1e7dsm1605587b3a.19.2026.12.11.03.54.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:55:01 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	davem@davemloft.net,
	dsahern@kernel.org,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Subject: [PATCH net] udp: clear stale IP options in __udp4_lib_err_encap()
Date: Fri, 11 Dec 2026 20:54:56 +0900
Message-ID: <20261211115456.3306831-1-malhyuk97@gmail.com>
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

__udp4_lib_err_encap() moves the network header to the IPv4 header
quoted in the ICMP payload before calling the tunnel err lookup and
err handlers, but IPCB(skb)->opt still holds the option offsets parsed
from the outer ICMP packet.

GUE hands the skb to the inner protocol's err_handler. For
IPPROTO_ICMP that is ping_err(), which queues a clone with
ip_icmp_error(). On recvmsg(MSG_ERRQUEUE) with IP_RETOPTS,
__ip_options_echo() applies the outer srr/rr/ts offsets to the quoted
header and takes an option length from there. That byte comes from
the original sender, so up to 255 bytes get copied into the 40-byte
optbuf on the stack in ip_cmsg_recv_offset().

The options of the outer packet say nothing about the quoted header,
so clear them while the header is moved and put them back when it is
restored. The error queue entry then carries no options, which is
what an encapsulated error should report.

Fixes: a36e185e8c85 ("udp: Handle ICMP errors for tunnels with same destination port on both endpoints")
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
 net/ipv4/udp.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -884,6 +884,7 @@ static struct sock *__udp4_lib_err_encap
 {
 	int (*lookup)(struct sock *sk, struct sk_buff *skb);
 	int network_offset, transport_offset;
+	struct ip_options opt;
 	struct udp_sock *up;
 
 	network_offset = skb_network_offset(skb);
@@ -892,6 +893,13 @@ static struct sock *__udp4_lib_err_encap
 	/* Network header needs to point to the outer IPv4 header inside ICMP */
 	skb_reset_network_header(skb);
 
+	/* IPCB(skb)->opt describes the options of the ICMP packet, not the
+	 * quoted header we now point to. Hide them from the tunnel handlers,
+	 * which may queue a clone of this skb on a socket error queue.
+	 */
+	memcpy(&opt, &IPCB(skb)->opt, sizeof(opt));
+	memset(&IPCB(skb)->opt, 0, sizeof(opt));
+
 	/* Transport header needs to point to the UDP header */
 	skb_set_transport_header(skb, iph->ihl << 2);
 
@@ -921,6 +929,7 @@ out:
 
 	skb_set_transport_header(skb, transport_offset);
 	skb_set_network_header(skb, network_offset);
+	memcpy(&IPCB(skb)->opt, &opt, sizeof(opt));
 
 	return sk;
 }
-- 
2.43.0
