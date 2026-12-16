Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436701;
	b=uCkz83dGf3Ud3YAHBD7XLIFbdLy/ZaoWLJxlFZMwuNGLLsopmtBniJqFpcX38PCB2U34
	 ElBx3rB4LlUxegnwN/f+7fjFjo7iUUsc1BMvzPMPcGpBy3Rn+u1hi7sNFKBdbXPIDLAbP
	 f5msCr3b9mIHiZaeDHhipjhZ3dA0yWJ0bEs6pIlqwE2Q3Vqf7zpNl//qKJMPbofTZrqeF
	 89zGgNGQxO5K/zfRc9JHEYmXTSaS1LA17MDNh+dGnq5wh1Jkgdhukn+RD1zzd2zbgyye8
	 1E4vEN1sWSaJe82tru4xSeNcDWf6ONNd/HITWWA0HdJ0SsuEZyvttV6HQnZBwQl64Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ulzTVyKp9/XonCp6fVZWiePm7ktZWrxoQbTVhssuc8k=;
	b=lsXT72egGbtB/lStmi98C7sU6cyb97GlNGTNHZp4V62x0p0XyOApHgGndEkrCvjlLfTN
	 6FLly90Jw+06VFd5Uo20S+a3sHk0Dv6DPWY8G+sE/XxR7JLPyfXfQzifjtbkODIDUhNyx
	 OaFy1UQonUGCaOt8+1iZoiUgmakSoL2KR65wNhB/L/xOYnZYHZxe7o/2dcW1fcYbnAEJQ
	 3RuOsQ6HD62SZtYBm0rzgTN0rkEvEol5yKZp+ImjRRTbEISJXQ9OfEzll9k5qDIQuKylu
	 U6YbEgPpEgrM1J2H0gk0ocg0e8dp2S8SryrnTs5jQxtV4+nwpkYQcODE2fWSvRabqqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pf9tMZ40;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE10606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:58:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFE10606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pf9tMZ40
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38431138772so2819362eec.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 07:58:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436700; x=1798041500; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ulzTVyKp9/XonCp6fVZWiePm7ktZWrxoQbTVhssuc8k=;
        b=Pf9tMZ40FRU1jOe2tvuI8MPP+7XwoBP390Bm7l+na+MDxLhKEkgtq+cFTdlNlw8idR
         mo2YaZnp4536Gu69CBVKWg3RUbjV5Gq8Gi3UvoXyKPOlVbumOoijxwFv4soiQClCQQQL
         T2V4o+MZOG+TebKzaIxBwXLJwEIPxiLyemondgq0/MaYWTR1zDbWF4h421XTPzpbPNSw
         ZYlCdRCNllnBmmluryYVBAqnGnTklAXpSei4U16k8HjGqs8f6bRSIZC9/nKiBEKwuFAK
         B1KzKtKdZM8Y3kLO6h3k31uYD1Odu2Xjvuc355+PiG8KSxAUJFogU1UO/TUZZNgzpYit
         ykWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436700; x=1798041500;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ulzTVyKp9/XonCp6fVZWiePm7ktZWrxoQbTVhssuc8k=;
        b=a321CPTzEQDzOB/jQhBKf03s3DaQF72gnIIRwGRgLzbahlFk0vo8dEXUdVgegRuEv/
         9/rH/YX++46lIlQGzcDY8v8DQNhTJeEKXf5WmsF2bW/S7D1QO5d2JM+s2bhDrOB4mLMw
         EVUsPn7Mw0gSjDx4dS+rjORjDSRFLuD1DH/aYC7RxzbrPWHq8g/QG/Qj9UOvnsvx9PYW
         7nboIPCEmipdjH8dwAy7n76ibIwjT2veGPcDQkhH06JHCoQTtSKBT35DappwjSdViVsR
         KNGzsc/lvAiOMrL+WFbLH8PCEOjeb9R5m12hU52C2A4a4nmMiSjbpUT68o16f1x1/nLH
         atBg==
X-Gm-Message-State: AB4q+uG+QMIQyBvty9XkOHOU0r9Sd12uZkZdsspWFHQc2w6sg1s6JzDL
	p9oOxN6DLaCgd3KVqT6xsszmj/CLjxmxTRtWqzRtiyY8jnX7V5/WG6WUgINN
X-Gm-Gg: AZFdTZepOG+U/ss70BvJUrrbm4fovWIWbE2siaiiVfY1vj6MIoz7HWHeMKQ4GG7q8ts
	UC1UlFwjI/YbXBvaZWPjGC4q5k1kuYCrH5tPBtAOpXgmuzpWQ8oFGGcxmkqkXR5Lq1QqinTw2sG
	31G0C/Pf9/H5wE+ifpiFj7BluafRmvr1FS4UZnGEWgOxvd3RXRf+BZsyd/c7XAG+zHC4jh81oZD
	tUGLhkL9XqHUSVb27JFHmh18qU8z6pt0slxazQ8pZC3OeE8CdbqeI/gw3pLK3fQQ9xNPzE5D08D
	H2iiZYP6SYnI0Zrqx9XI5woXoD3baTBoP/UhhBWFBuWQhrP0/m02gCy4nvcrZxDE9rtXNn0jWiR
	K8dp6GNsEC2LoPXK+AgFD4RSm4MqlWyQ6f4VrCuIGToLgmdz9tXtI5EzVL6InWScksdcYHcTu1d
	QMU1y96o5km0y++k5Mek8TepuFKkQcR6wfYJo2TA256MhWfQHdL7lzmxcmjA2T/Rc5pefqjuGIa
	vjaSzYHtfDjo35IvVys5o9ptb01SWUCsYuvHWzQBp2GncnWYVQABLZK2P5DDIO6QrUSeEofRVeo
	R+kowsbB4P4yvvB025/XfSdyRpZkfW+kQB5P4xb0EiEUmgOToyBIFzXzv0ZRFo4XmImDAX2NDS4
	xJINT1X3HRJjCrOhls+MEF5v2noe+47CmYQ==
X-Received: by 2002:a05:7300:8c2b:b0:38a:654:a30d with SMTP id 5a478bee46e88-38a53f8efbbmr4633651eec.6.1797436699807;
        Wed, 16 Dec 2026 07:58:19 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm11066196c88.12.2026.12.16.07.58.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:58:18 -0800 (PST)
From: "Jonghyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	davem@davemloft.net,
	dsahern@kernel.org,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Subject: [PATCH net v4 0/2] udp: restore the network header before the encap error handlers
Date: Thu, 17 Dec 2026 00:58:10 +0900
Message-ID: <20261216155812.2796911-1-malhyuk97@gmail.com>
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

From: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>

__udp4_lib_err_encap() and __udp6_lib_err_encap() reset the network
header onto the IPv4/IPv6 header quoted in the ICMP payload so the
encap_err_lookup() callbacks can match the tunnel, and only restore it
after __udp{4,6}_lib_err_encap_no_sk() has run the FOU/GUE error
handler. While the header sits on the quoted packet the inner protocol
err_handlers run with ip_hdr()/ipv6_hdr() pointing at it, out of step
with IPCB(skb)->opt / IP6CB(skb).

On IPv4 this is a stack out-of-bounds write: through
gue_err() -> icmp_err() -> ping_err() -> ip_icmp_error() a clone is
queued on the ping socket error queue, and on recvmsg(MSG_ERRQUEUE)
IP_RETOPTS feeds the ICMP packet's option offsets into
__ip_options_echo() against the quoted header, copying an
attacker-controlled option length into the 40-byte optbuf in
ip_cmsg_recv_offset().

Patch 1 restores the network header before the dispatch on IPv4. Patch 2
does the same on IPv6, where the error-queue consumers are bounded by
skb_tail_pointer(), so the effect is wrong cmsg data, offender address
and ping socket matching rather than memory corruption (noted on review).

Both share the same origin, so the Fixes tag is corrected to
e7cc082455cb, which added __udp{4,6}_lib_err_encap_no_sk() and placed the
dispatch ahead of the network header restore.

v4:
 - Correct the Fixes tag to e7cc082455cb ("udp: Support for error
   handlers of tunnels with arbitrary destination port"); the previous
   a36e185e8c85 only ran the lookup on the quoted headers.
 - Add the IPv6 counterpart as patch 2 (review).
v3: https://lore.kernel.org/netdev/20261215153733.1103405-1-malhyuk97@gmail.com/

JongHyuk Kim(MalHyuk) (2):
  udp: restore the network header before the encap error handlers
  udpv6: restore the network header before the encap error handlers

 net/ipv4/udp.c | 11 ++++++++--
 net/ipv6/udp.c | 11 ++++++++--
 2 files changed, 20 insertions(+), 4 deletions(-)

-- 
2.43.0
