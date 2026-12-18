Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619540;
	b=ZyGu89ej82UqXzbKsZsnOK3qHX+mO6xuCZ0qKqm7O76Av7rpGx/mlPie8giTxq5xnCFA
	 Ubh/6rJf81GPYLYVryUQUI4GxY+GQa0tHZfdLdwJ5MSH9+arPrXD2DBvUVeEVDskZXAG7
	 67i94fneV0c9lRHWsQ3sLKV4hfEhUCl4lC8xEVGzwR+JO3Go4IgXk3ph8rDGQ5uJtNNXB
	 o8R/VsGB15fSX9Dl1mzkWEwZfL7YsRBIqMLIthiJ68Vq0LtYtC9wgEx6tNJvKOcvWYiv1
	 lwKb/1f4QmVZ/6mGiYzzNCMjyU/67lt2nPVbovlToNAHvC6mOE7h6ttov7neNp/Q7gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DBGTTUxiG2MDdvNzNpPZprFCLWez97KnvIUZPAyak8s=;
	b=ceiEW4ybS7RtydJ/EiN5v6UYLo6yxyjaCRai9zILMwGlWG2nYrH2E+A5FB7ApsVZLmf2
	 eJnLP/sOdCjwM/RkvXQRocmbJY1WC8bpu+P2jgngHbfc0UpJbe7q85EGG3SJajV6FqdWh
	 2uN4QFub1DC49cCROxXfcg70/MCjsgWCIqTcqWXer89L2wZBh5qk6lp0xeyeXm5wcuaf/
	 JnmvXGyk3IRrZnIih//KTn81QsUif/vDi3iXHDLklMqxLpJrTw0Dan0J9I347oV4pSXqC
	 5w1CfpgaskFohKFHSZDLpRjZHIOKex7LKCv2F9HQF4OlP/SbfbZq0FANRLvwXkneOCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=l69bWIfm;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6D9D606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6D9D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=l69bWIfm
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c521de65d01so380053966b.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:45:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797619538; x=1798224338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DBGTTUxiG2MDdvNzNpPZprFCLWez97KnvIUZPAyak8s=;
        b=l69bWIfmFjo+4TdzrUAs3h0U9hZFPslauf6x6yapOKOP0nBYt25y+s327hFvQY/8so
         QhAaokWY7B1cQMIJDZMwHRkVO9SmniRpq0ooFcOuKXvnJR63l/i9pWhmDGiQXsRrHFwf
         fLh/hFDLm6lQqzbVV4wh4yKzf1uQLGOE2ustcvJ6E0nN17Dz2gIXHgGd0sSp58KEAZwR
         h2T9qoX02uXVBGz7n8sMl78xMP/mw7lNYmXFsOLyfh5du/vsGC+HBHbIfKSS7D/t+t5e
         pLzHraUlM6T/Ax/au+DOi69Bs++LqxzaHKFCzi72GVb8k8z+Gxa3BvrGgyKX+g6bmmtl
         cd4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797619538; x=1798224338;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DBGTTUxiG2MDdvNzNpPZprFCLWez97KnvIUZPAyak8s=;
        b=UssFK/5v1aW7o+qcZuGkC8nISQrhuWzTwUNZ1AUV6iLsw6jtcX2aA7j4c8HhaM8DR8
         ekgyTg7zd1Tg4EB2jasAjnNpvQYt1cb3Pz+/MWDVGDWMTEJtlJAS2FDuT/wYrLQ8yCQE
         AnnpbXWTYXghg3pGeddOg6I2100ee0j5lWIvA1n3z96apGk1mgDNtTYFuJZaeiIcYTlE
         l5hjo6l4h0OW0rXWFK969J7E9jxT3VMYJc4MHuy8NxBCiX7/01XbrgGR5px8Br7Kt6nK
         7M43tAy/R53SlqwrSKHA93T66Skv9GsJTCRDCADmi2Vqg6Ulq+InXLmSwzbxohz4V+CM
         OJ3g==
X-Forwarded-Encrypted: i=1; AL+hErFXJ9DEv0+GlHnMOPh9D2HlMOMMOqijxtfnScH4LoIRdDgkW+6vlGaJvdtZAVbUG0tafMwj0IY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFA0468SDqpUk76Wv/LCHsBDd8OhFB4YJgGvKE5I2aUycaeckF7
	02CrZ4TR7dhZYRnqDH0J1P/019X1TyjReHD/11uKNFTF4ykfZ8lCkZu3WstszxwY5g==
X-Gm-Gg: AZFdTZc/5sQrUmOEPhQArkp3pKrBrTDkiNVLFW7enwn2Fven+pBdpCBoLijmnHH1cDI
	OFvyCkHGdx5vRBQRa3kVwC/jxT2V8qA4wMgU5rhyvARMuAD2vHs54ECvl1KuKw16b63CQmViEgM
	llo9NWbaz3GA6oq6wE6326pG3/bsJAvzIggSvC/+pN6vEwHPOFL+90ud5FyNvTYiz02oFt1Hmj+
	pdw2JfUT1DFN8pqKLvti4HT+o3TSQa/jSW0VrSUX0h1HGNxmLK2HiRsk3zvEz06NUJbszQIjLrK
	s0i/EyQ23UmRGU2bqOzUor8CGeDAKbHrMde2RnKkphezq4tXOO03AVUwdCwOKzD4R2JrJkFWagD
	mRYWXlQTSyf9yQ8VtrFSSBFZ7s+l67XloggAVZhk+U/DtCvYa3qUW4FJ03enKeQSyalYRO4eQqW
	dHERJxP/st2a1QwoVUX8vz5RwuXUUlC2IQ/2D4d9LICwMxuK2DcGrWIqtCex0/LkYNvMKfc0aQk
	dtOoC7HZ70v0Px4lcAx2Da3NdT+K8UfKtt2euAbzSfL7sSdLo/SHheoH4j9/Ao63LUpvJagjWoe
	2juxE8jm2QEYHHZFhPx5MwZ/fT8ZPmTPphsTSUaxAqIvn/j4BJjuYTZAQnKvDOhpBRdyGrVzOeC
	QCj4ME4b+1gPyUwk//ypocu3nbd4/ltl43uO5ZPtzxoSngvkZdevQWMVHUkiVX/xtizS890FMuy
	5YrKlbLZyXimxDCt9JndiqsuiaoGA+uAgWRtCvLeJRspqo9VuZPbjC70csfq6P4w7qaYpav+80c
	NnB4M7Jzs6UqC6/XCyi7cN821l/9cZGfOmlpWn99T+bMyCVkFuJOi3Pz4/w/I8tOYOrLipx2RFI
	KKqahnQTNkZ2DEN6RhobJ43mXORWJGlUUeg=
X-Received: by 2002:a17:907:7291:b0:c51:c6e1:3cf4 with SMTP id a640c23a62f3a-c56a326ffecmr496526766b.6.1797619538112;
        Fri, 18 Dec 2026 10:45:38 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599117b734sm15305866b.34.2026.12.18.10.45.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:45:37 -0800 (PST)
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
Subject: [PATCH bpf-next 0/3] bpf: lwt: fix IPIP and forwarded tunnel GSO in bpf_lwt_push_encap()
Date: Fri, 18 Dec 2026 19:45:28 +0100
Message-ID: <20261218184532.1340667-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

An lwt xmit program that pushes an IPv4 header over a TCP GSO packet
loses the packet in two cases:

1/3: the outer protocol IPPROTO_IPIP is refused with -EPROTONOSUPPORT,
since handle_gso_encap() matches IPPROTO_IP (0) instead.

2/3: on a forwarded packet that is a GSO IPIP or SIT packet already,
bpf_lwt_push_ip_encap() moves the inner transport header off the
innermost TCP header onto the middle IPv4 header, and
qdisc_pkt_len_segs_init() drops the packet as SKB_DROP_REASON_SKB_BAD_GSO
when that header's source address is below 80.0.0.0.

3/3 adds both cases to the lwt_ip_encap selftest. test_progs -t
lwt_ip_encap under QEMU: on bpf-next/master lwt_ip_encap_ipip/egress and
lwt_ip_encap_tunnel fail (1448 and 1428 of 5000 bytes received), with 1/3
only the tunnel case fails, with 1/3 and 2/3 all lwt_ip_encap tests pass.

Both go back to the commit that added GSO support to
bpf_lwt_push_encap(); as neither case has ever worked, they are sent
for bpf-next without Fixes: tags. 1/3 was found by the Sashiko review
of another series of mine, 2/3 while testing GSO of forwarded tunnel
packets.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (3):
  bpf: lwt: accept IPIP encapsulation of GSO packets
  bpf: lwt: keep the inner transport header of an encapsulated packet
  selftests/bpf: lwt_ip_encap: cover IPIP and a forwarded tunnel packet

 net/core/lwt_bpf.c                            |  15 ++-
 .../selftests/bpf/prog_tests/lwt_ip_encap.c   | 102 +++++++++++++++---
 .../selftests/bpf/progs/test_lwt_ip_encap.c   |  33 ++++++
 3 files changed, 133 insertions(+), 17 deletions(-)


base-commit: 769a1630fc9746702aacac6c5aed1c7e51529be0
-- 
2.53.0

