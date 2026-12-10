Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884094;
	b=oYGCy9I0pb8Ky0tLhnyQmYEK276TTKsnbhwFrTeAo+ZYv4ho3hs02NsYjcdl6bfv+463
	 2EArVN+t5s6AIezswjkYOTIcxWI8Uba0C2Ggg124YR9QFeCe0WwwgX4fZhFpvKh4ttr+O
	 jdvtCG02etOa0QRkr6297Jo9OG02loRlYiISSGCfXCIYKNp31usOgEQ1MVM7l3co5RIDC
	 pPX3K4yDIpp+0a9JRoT22bqZeuFLzsD1zkvOF/731p9KKoUb11/ek19D6V8VDhe5jFx+D
	 QfZM93aOOW3v2ODOwA22ZxQxf+YkEd3TzZoWrmHfG+olyn5qR08luADua9Z4zv1lp3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884094;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mLUHHq9qxmgtFDr67ZxBj/wJfBUlg1cPCRGNj77+NJ0=;
	b=G6kxkgqJ+z4ih9qIX0l3YYCgIuVmCKiJbL2NwVu9/Y98wQNGSozNhfiY+QNZEvOCAl4A
	 Ds7UpMipYbKiV1IbsyrlGipFt/hExd8b1ucultJXysRQ7eoLaTdUep3WMUwZ4QooknPj5
	 2ZmJcQHY+zAWxJAXT3ehBnhjaoRNCwN8yUc2ZagrHjo0EReNt0TGM67gDPa5iGXO0QdKo
	 h2IXbFcS99IgUKfjP3xCuorS2qTDTA+2LJz/YNn75weZ/UDpfZNbf+StcfcJENiQ76Rvd
	 JlYSMsJLvUZTxUMAdU8p1SQrDnfLs/Z66/L0pOEZBnyV72L6t91TvG3OrJJTV86eH1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1g4.org;
	spf=pass smtp.mailfrom=1g4.org;
	dkim=pass header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=iUldCBje;
	arc=none smtp.remote-ip=185.70.43.97
Received: from mail-4397.protonmail.ch (mail-4397.protonmail.ch [185.70.43.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90D6606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 06:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B90D6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=1g4.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1g4.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=iUldCBje
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1g4.org;
	s=protonmail; t=1796884090; x=1797143290;
	bh=mLUHHq9qxmgtFDr67ZxBj/wJfBUlg1cPCRGNj77+NJ0=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=iUldCBjex+lBczcAIJ5PaPy+UNnI5c+TKtX04zw5B4wWCTbBwaKEKjgHssnsYSr2x
	 V77yNMgwi6VRcflu5+bXiNx0jrSuUzr1GqvndhvN3zv7DZz87Yv8PZmj3sV0San3/s
	 Opt9gzaSLg0OWVymcT9G0sqFz98WPyffnkUbmbY5tvOx8K3gsMpjpkdl3NSHDUS8J8
	 RXQi3qmaLU2Cxy1dj7S6Z9hT6Kxi2lOPURjw0DOJPQTfOjPtbB6na86XYx4Irsk/ro
	 4i7PWLto4j8uZPAjrkeMzJZxC9X5q8EspC/6gln3p9BJMoKxywwbeA7GTpp9IOlif4
	 P4lqymNyhu0fQ==
Date: Thu, 10 Dec 2026 06:28:03 +0000
To: netdev@vger.kernel.org
From: Paul Moses <p@1g4.org>
Cc: edumazet@kernel.org, ncardwell@google.com, kuniyu@google.com, davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, fw@strlen.de, daniel@iogearbox.net, bpf@vger.kernel.org
Subject: [PATCH net 0/2] tcp: fix CA state on open
Message-ID: <cover.1796812457.git.p@1g4.org>
Feedback-ID: 8253658:user:proton
X-Pm-Message-ID: c93fee42d6d8853e65a285c38184f0bc8ae5720f
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Patches 1 and 2 fix the cases Alexei reported [1]: stale CA state
when a route changes the algorithm or a child inherits the listener's
private state.

bpf v2..net: Split out the two TCP fixes. Patch 1 is unchanged.
Patch 2 uses the existing clear in tcp_assign_congestion_control()
when the child takes the default CA. Drop the prerequisite note.
v2: https://lore.kernel.org/netdev/cover.1796374535.git.p@1g4.org/

v1..v2: Add the two TCP fixes. The original BPF fix is patch 3.
v1: https://lore.kernel.org/bpf/20261130065659.621451-1-p@1g4.org/

splats:
p1:  BUG: KASAN: invalid-free in tcp_cdg_release+0x38/0xac
p2:  BUG: KASAN: slab-out-of-bounds in tcp_cdg_cong_avoid+0xe14/0x11c4

refs:
[1] https://lore.kernel.org/netdev/DNASOXUN4KAE.1IJL3LGF4E1DO@gmail.com/

Paul Moses (2):
  tcp: reset congestion-control state when the route selects a new CA
  tcp: clear inherited congestion-control state for a cloned child

 net/ipv4/tcp_minisocks.c |  4 ++++
 net/ipv4/tcp_output.c    | 10 ++++++++--
 2 files changed, 12 insertions(+), 2 deletions(-)

--=20
2.56.0.lol.gf7de81456940


