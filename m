Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709779;
	b=FhrlOxqvXMMdA8wEgcAVBuIPk2fl007+VhHnfZWxXqq4STV501HTztjhfkirj37f6fjx
	 oWfaxFuE+i3c2hVtP6lMqAQnbRkiFeVrwIm19WWoOKNTb+nBVeVYTnz9fVI740QqVM3Xz
	 YZSWfLaGp5NUiWN7RWP3dIbU0vbhjntIfQFWtfDXNdtzzKT7DIwQDwWzZ6X9Wwhz5u0ux
	 VQpWlmuo8QoYLWac6BqTRepb7UOoUUdoRUbEFd/etmJbgsqq57KhlmwtYscPq+563jpoZ
	 G56d+Al/u0KT6M4Cr07Mwvk82GyNI67m0187RwKhZSeWY9y1r8ebz/mwg2VKUpuG5cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709779;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=c8NUvRw2nbRd/e+tYtXPBzdg8fM+gvjyIbufGcfbEbKX6j6ojHx479pwKFMubv0r9508
	 x1eIkjbumITtL6JSf1YMjKkE45k1JVV1BEF27a067ELKWe55177hiS8Xq6wxV+FQ+6+i4
	 NeA1UX1bQ4M3HthgxCvKXLR/aMFTA7fKfT8UzdsybFoOin9xDy3I7b4KWj4o7rCjzV4U6
	 ononyOGx3GobN0AQlEwk0hLuInXHLIfkk1gqZwB8WTNMhKRZb1d3WQYloL4mtZdwKMmFC
	 4JFtrj1YYFBV2hjNu2H5x7l0wC61i5kjmwjPc5O/fhREy+huXXTLAm2iRH7XKtEOPhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLl6iE6H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB55606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLl6iE6H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E40C1F000DB;
	Thu, 31 Dec 2026 09:36:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798709779;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CLl6iE6HYMNCw4S/nSt2bNUsdc1iHdhpjlwD8iB4rlRgvkdTo1bCaoDPwmfq6LksW
	 8e2vCX6AxiAvmmX48+RdfM+zkcfF9+2CYBOPaEB+lwX+NPrBbX33rfY5RpP+6T41Pa
	 IjChKnk5YMEX9zzKVkuLDBnbsu/CCYBhYSoPYKcb0ceJ2moKYsE8c/u+Ut98VrcVoR
	 i0gw6OYpUul2EuQ3wS7P4AdUlVwBuMfdnx7WA4ZwhW5SdyZE/sjd+ynCWABRpTzF7b
	 3bFxu3lhfPCS9AjaQellxvjMnaU5+WVk/igqmpiQVJmUvSvcs1PWNiAYBz5G0CXi0d
	 qe6FoeuRw/hxQ==
From: netdev-bot+sinfo@kernel.org
To: Dan Carpenter <dan@pereq.eu>
Cc: Joshua Hay <joshua.a.hay@intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Emil Tantilov <emil.s.tantilov@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Tatyana Nikolova <tatyana.e.nikolova@intel.com>,
 Madhu Chittim <madhu.chittim@intel.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org
Subject: 
 Re: [PATCH net] idpf: fix NULL dereference in idpf_idc_vdev_mtu_event()
Date: Thu, 31 Dec 2026 09:36:17 +0000
Message-ID: <179870977783.3287.15945988212033518109@kernel.org>
In-Reply-To: <azYhcfY6DUqgFQ3l@stanley.mountain>
References: <azYhcfY6DUqgFQ3l@stanley.mountain>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
