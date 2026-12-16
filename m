Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429162;
	b=QdwTgR9s4fYyqSeLouC6eT9m4ikPdHc+BbQlYPvzE6TOt3exECvQ5WyJz7V8mrqHuczS
	 xzMhxIINvWZIx000BhaR4uYQFLYxv4RXQ3CPk3Ym78XweTJNSAtBiJQoPBMr1NeTjEMuO
	 3Lo3DriBc3n9WeMpZFpsPwp2TgoAbp/0NiVnJ6Zm0mnZF0bssquQcNuIyK3llMW8/06w+
	 0NbIbdRe48w2mQ1AB30GA0GvEwOIydCsj+foeUAqVZMV0qqoCMUfZZuU7FwnwEzaI02N5
	 C+ledTRAlB+L8ekkDzeN6RHqebwhALYw4beiv6GGPoZZt7aJZ2xxqwljBOXao4qdtfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429162;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=h2fbJu/nug/3J48aZLjXXPCmdrqG8K5IMfwIUlMbiqE=;
	b=QVE7W1hEO/3iXJbwIAoKTjhHisSYnZVSEuEswEg/voUk6a+h9Wk/2KCsLM/Xgm2CEJub
	 OFpWBylJiwLlQkilL/IEt4qVcBHmoBy92kV7U+mUd7RVro4IlaWjKzWf1RCtkV5tnx2wa
	 3GOJp5bOiepcb8hxI4OSJGOqK0Mt/+Ma/2himzCwCQGD0AOG9lzdk/7ZDCbl7MI7yJpAq
	 VskRgcdeqmr9i7y5vAwvk6dTCRapW1OHTicI7Qe4GNYj32OEE3Yzhf4WjifXVyf2v+HSD
	 QJWYA/jm8HsrmGRiEhVoOOVcnYIRm2RSnCJ0eI4OvEthgAMVlgHl/yy7Q4r6uEn9djQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RtmSZv+L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19CCA606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RtmSZv+L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94E751F00936;
	Wed, 16 Dec 2026 13:52:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429161;
	bh=h2fbJu/nug/3J48aZLjXXPCmdrqG8K5IMfwIUlMbiqE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RtmSZv+Lkax2hlsw4gr6/lDdinbRehXXGFnpPyNp/5QB4OFa363sChfXeIMk7XvDV
	 rNzRRAiqJ1g0ArvgqolNf1l9hXwiYT5Ct1VcuuV2PjjzJxp7rzLOr46iXQ8RGEhREw
	 de61oDn4eyl+1lbBoTBJCrlAkpxafA7lsPU9iQt2yj0RWKt3isb3mWAHnZsoJFQd1E
	 2bOxsEltvW9jBm7LGdzsPlO1HgsS7lfGNzrwXcb0BuxE9Rw+bYpAA31VkPXeIp7/7S
	 9JpFuoS3BvtPFAT42MBCNOYO2OJm3ySG0/C4FrHdBsoXhHrmncbowJNnRzCsI+oQy+
	 kqrGch6SBJ3aw==
From: Jesper Dangaard Brouer <hawk@kernel.org>
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: Jesper Dangaard Brouer <hawk@kernel.org>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Brian Vazquez <brianvv@google.com>,
	David Decotigny <decot@google.com>,
	Li Li <boolli@google.com>,
	Kuniyuki Iwashima <kuni1840@gmail.com>,
	Toke Hoiland-Jorgensen <toke@redhat.com>,
	Mina Almasry <almasrymina@google.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH v3 iwl-next 0/5] idpf: Avoid IOVA exhaustion under DMA-FQ IOMMU.
Date: Wed, 16 Dec 2026 14:52:36 +0100
Message-ID: <20261216135236.1959324-1-hawk@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ayCVeKTe-SLm3B7A@google.com>
References: <ayCVeKTe-SLm3B7A@google.com>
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

On Tue, 15 Dec 2026 10:20:35 +0900, Kuniyuki Iwashima wrote:
[...]
> It worked without regression, so I'll switch to it in v4.

Before you send v4, please add netdev, Toke, and Mina to Cc (added
here).

Patches 3 and 4 change core page_pool and netmem code, so this series
needs review on netdev. Toke wrote the page_pool XArray DMA tracking
that patch 4 builds on. Mina has been working heavily on page_pool
and netmem, and can help bridge context on the IOMMU DMA work.

For the newly Cc'd folks, here are the v3 links:
- Cover: https://lore.kernel.org/all/20261207090747.2862150-1-kuniyu@google.com/
- Patch 4/5 (page_pool): https://lore.kernel.org/all/20261207090747.2862150-5-kuniyu@google.com/

I plan to do a closer review of the page_pool DMA unmap approach once
v4 lands on netdev (or here on v3 if you prefer).

--Jesper
