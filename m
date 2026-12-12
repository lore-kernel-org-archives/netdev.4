Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093044;
	b=yzz4uBqfphrAXakCVH5UX1avMMqKccEIGAVZXx9XmKMJO48B65QWmWk/ZzZjj6ni4wcj
	 IwLpV9ONVZuD9zkKojDo2DXEDFOJFgU0qLjjdgeUKXgcwL5Hcz+lDQYKfghvcQ7znnDzq
	 Q92iVuKYO+bPnHJ9sr2bfBp2gIQQ3bepii45t9pAM8AXFWQyAwUu/ROdjIRFaAjf/neuE
	 RHl3BaZwNhDNz0uPXIsWwKhz5U4JW5dHZXVYCrl587pxi4274TqaE+cKIMGD+NQyFAoog
	 1o3H9pdYj8ydYGhnFp7cPj4MOoFYn5VRFSWB7lC/+XWqNGWqFiWOd0XcjouaRjW17bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VOcp9wGIbchIcIRoijzIN8rE56xHxDfj5vd7rRqIz5c=;
	b=bLPwXbXaPgzppfv1FKZTn4ge0dhFFhES31wl597Lvnfq6Z8fsX0wjjWezCVqxxRtZ+iA
	 Tt9kY81XZZrkm0lDiyWOAPcGfkhXrr2XpPRomPDMdAvK+WSBJUl2Nnw2d99fF9bPlDLED
	 0Mc3Oteo6Kw2fpi4QnVB0xGRTBgDehAaicvLKtNrw0l62mnfIKTGcqoBxOraPzTYXveqQ
	 8Md7Y3eiO1w+V5/vhnamLf0im95/BXJw2msNHZFm6GTsie94DK6AqifZXsKutS+RqaiHm
	 SV4AZmo6GH5+Jm8RD4DWjjV76eDzj+v52blxpldF6y5i3X9ZNqKjgmpR766/WO2gZMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=VZgWfRgc;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80CE5606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 16:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80CE5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=VZgWfRgc
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5198302d38so271307966b.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 08:30:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797093043; x=1797697843; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VOcp9wGIbchIcIRoijzIN8rE56xHxDfj5vd7rRqIz5c=;
        b=VZgWfRgc+XpJ/jBQrs2d2G/aNtIGk+z7Qx5x+dlRYr7CWufVt1b7mEsROqO8N/tG6C
         6JFYziID3T7dTyzmKIgBv+tMIx2veKH31ntKsWA3wt2BxQ8CTaSGMWeji3lTPKVtRCbu
         SYOVEPCyb/DWcYhNAnOECwbSx8zSXfMeaUGvCxRhHx8XfR7DRQ79ioleQ8/gsoWo0Ckj
         TbJnD8z5fEkLKGTYfQ6eloZ7hzKPjHE3j4EFzLsqq/BXLJpRzoOqVuFxuAxNI8FnqelB
         Up8/0D+bSTY3Y6gLKr+GMv1J4UW/vje6/i4ymPbkJCjyOFV8eiIJvMSeCi/sB5zOo+2x
         S1bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093043; x=1797697843;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VOcp9wGIbchIcIRoijzIN8rE56xHxDfj5vd7rRqIz5c=;
        b=fsoLJueU6LA7wVY33xrwttA3f+Tb7vo30rDP/GZGYVB2Og6mmeIYcco9wlzH/eI0ei
         4oWRYfKrkKZeZsZ6Nk/Xl5i3+deND286fkUKbhaiUb8PmBxHtOH+/nGkcu3yCWIwi37i
         +4TeFfxLWkgFtPL6+JEAXYL97cjvzbxdIcmrHratKuiXO4vqPX8+p4cg8NUrVkUTqNDO
         rMjA79sk2ThdSHUFQ8Xsk4p43NmUOgO1SoP/yfsTKC9GWFMvAr4bVnXau4E7x80PbCUT
         J++cIdNL0cfKjS+1TSGIIs2ts0oZ/VI+V0bJmau5ACVbVBb9dgS0pppzmvxwF3+l6Omi
         wLRw==
X-Forwarded-Encrypted: i=1; AL+hErFLYmE5JPnesJLwZE4XRf1XcgUmk6/86pNDrSSxtmuA0j1xzpTBiDcKl7rOB4zCgxpwyEnDAAg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EEMeiyiZGDjfPeGKOW+JVQeXJkSaZXkuVXW4M1UqYyc2ekGJ1
	+G0qdUpHfNI3zUPbLxPa41TlhPfm5FgsKP+JE1bNBj3L+bEGZoFz+tjJ100vsnlTAA==
X-Gm-Gg: AZFdTZdy/+JSC2gOQQqSiw1DvgawV3e601Oj4vx+JobyG6IAV6bTD3x7wDHGlOkxgqf
	6+m9GU/9B8b8aftR2vsndVNBTA8/R1xSiPsRGIEqelMUsLyOKPuDrjSYABDxuStMfhZWJbGWcc3
	sbQ3jyxarkuzffSeZrQ1pzh6TthLWZPZMtVDAeFxK1ODGiBIgbQRqH34LMpu1pL9fcOZgIMG+gC
	XKoOCwR/AsLJcke4MyrUvqTF4lJisJJtKHxB5eITZkWuMHErf+1zwfg074qObX31MdUi+PbGAjs
	qsVj8XBDjqNmyNf0YDasdfX7SaAK6bfTthUTToczYsvwmxJDGbxeyilztUg/DLYuLLucMD0hwx2
	ihjOOP83QCEWEaX9rBB+gsxtryYdZx0jHSSAhgeyQEaHaf5zE5VggygWBz25SXrLbHDkPgTf4Uk
	oBG3Q3PzrTXpDWlLGX2TzW3WoclC1qwx1V+om4OUPXgOIaEZ4NMXHpotUCm7e7DeLP8FSkT/6En
	h/lG4Kmt2Uj7oaSUY2e/I7GUnO9VH9xE4Mf3ZlGFQfJl4fhEr7YrmgeYEYfrWgKcKyB+S4+Bj7f
	gHtLx+gZ+SfXq9QMxXgzXbGtfxB3SAfBDDidA2Lo/tuOF9I6i1weaLQa70BmKozfA26dkInNFpp
	Wi9BVjjYwNhVv0gMGvZbUfNo25RucgMSCwl7kYqGD7MDBtRgUsa+d4jRpwdj3dge34ocAVwKlhQ
	JBg+JCamvuPh4x9vmf4ok6jY9nAFxv9GwryX98OSitZPV+q8YdB7wQO/K7qkVdp/6WR7QQaG2q3
	piZSB15VeZtVRynMckxLx3vOoRB2DIeDCpjFg67TktoRX7XMmkXDqakStxUk//57kMn9jf1tTLz
	ss7QmyVijik=
X-Received: by 2002:a17:907:d94:b0:c50:a7c8:9541 with SMTP id a640c23a62f3a-c55ed836334mr132678066b.2.1797093043001;
        Sat, 12 Dec 2026 08:30:43 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d095085fsm206064566b.23.2026.12.12.08.30.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:30:42 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: antony@phenome.org
Cc: steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	cratiu@nvidia.com,
	ilant@mellanox.com,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: Re: [PATCH ipsec] xfrm: set the inner transport header in BEET mode
Date: Sat, 12 Dec 2026 17:30:41 +0100
Message-ID: <20261212163041.3651192-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axgGzLV0O8LfSqWz@bern>
References: <20261206230503.627379-1-julius@bairaktaris.de> <axgGzLV0O8LfSqWz@bern>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Tue, Dec 08, 2026 at 02:31:56PM +0100, Antony Antony wrote:
> Do you have a testcase? would you like to share it?

Yes. The one behind v1 was a QEMU script outside the tree that pushed
GRO-merged TCP into a BEET SA, once with a netdevsim offload device
and once without one.

> Is it something to add tools/testing/selftests/net/xfrm_state.sh? Would
> it fit into that test script model? with software offload.

It fits. v2 adds beet_gso_ipv4 and beet_gso_ipv6 to xfrm_state.sh as
patch 2/2, without an offload device: s1 forwards a TCP stream from a
into a BEET SA and the ESP GSO path runs in software. BEET takes the
inner addresses from the selector, so these cases use host selectors
for a and b. TCP completes on an unfixed kernel through
retransmissions, so the case checks that s1 drops nothing on its
egress device, besides the data reaching b through the SA. Without
patch 1 both cases fail in 3 of 3 runs, with it they pass. v2 goes to
ipsec-next, since the bug was reproduced only in QEMU:
https://lore.kernel.org/all/cover.1797092914.git.julius@bairaktaris.de/

Julius
