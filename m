Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589988;
	b=Wv2mZvfjPrFdrDJMglDAb39z9cHxZwt4d519oXlTLY5Y3TsYH+qAS20xIfP+0vH09ieG
	 A76oAN90c8YewtAbF4YWZO9JRnOtsKzXEY9EEfHJZTlvQtXD9q+xqDFDVoPAbIerpFlBe
	 qXWgBcDjwya0tF/RWLAvVejltCPC+72egQ6D7nsW59EcorFTz9l4nzyheiFSFISTzz7AZ
	 B8fwYIZacKlTJPjEID83GWSu4n7BrnMh9rtufzms0hPRAFnBnKvsgRe8+zwnLkmNGpx/N
	 5493L5zUxHNcv54Nj5mjr1EfC+2/+c15k3KaAVY/rBKphOsQaZ2ZKJ2U9pznubD1czw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589988;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qVgjAxZC58lSZWAC928yIUSHgGRPvUbD8aWRSq5/1vs=;
	b=tqJ6gN4Bpq5gSyMIXhwwffFub/mzQ0jqNByH1zUirjyMO+X6x6vXnx5QpcvyG+kHobwt
	 6u1y3TPVlK6CRYaqcACeTISJ59OID5LOFsE5maTlLccqF+2qzHmZSKJfdmMhWM3Y/edmi
	 2gWlyxEoC1qGwUuocXiZKBgJvbiHupNhz6JyopI6+AYUzANriXE7/WZjln4ZbcbWfFsYe
	 4NSrYR3ZTbRqQTfd9xfSrchD510ZoB5VeKUge46QtxEpqcKMnjej+C2n6DJE6VgbmcVdg
	 Dq/IE7guua4nwQ1YkHgO5gegNbJTAqvk9kz2kVAPlb/FBLnDzKw5SfttkutwJuI4+pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLllMdIM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B060606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 00:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLllMdIM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B7E81F000D9;
	Wed, 30 Dec 2026 00:19:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798589987;
	bh=qVgjAxZC58lSZWAC928yIUSHgGRPvUbD8aWRSq5/1vs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=CLllMdIMZLTnPp7sY35oyryQ+zpZCzHykUWJOiqp6ACqSznma5ScvpQtbYE5aIwOw
	 teYhXJzrh8vNzVXqNq+qw3A5ymX4opAQsr8fRBh9IwVvtkq5+WAajv5US/vTNqIoYa
	 0GFi1vw5QvndV3IykR9egx0gJl8JmEUS+zezbbCFcKH2oG+dphKaUbxUrXfYPUQLts
	 v369s/UclYNnDkAcEqTkGOKAQAj4Zz+lchQ4N6cjNcIyoIfafLmovuvs9//E607UX8
	 flKD7WSeLCy2fyrR1GgOV3rZu84SdsVs0Vp8/abEW+Oz1RCWnUjJLNnRUCDmBk/JAx
	 252aY5s114Bog==
Date: Tue, 29 Dec 2026 16:19:46 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Ahmad Byagowi <ahmadexp@gmail.com>
Cc: netdev@vger.kernel.org, richardcochran@gmail.com,
 vadim.fedorenko@linux.dev, andrew+netdev@lunn.ch, horms@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com,
 willemb@google.com, jiri@resnulli.us, arkadiusz.kubalewski@intel.com,
 jonathan.lemon@gmail.com, milena.olech@intel.com
Subject: Re: [PATCH net v10 00/12] ptp: ocp: fix SMA routing and DPLL
 selector reporting
Message-ID: <20261229161946.41d1ac4e@kernel.org>
In-Reply-To: <20261219143319.46964-1-ahmadexp@gmail.com>
References: <20261219143319.46964-1-ahmadexp@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 19 Dec 2026 06:33:06 -0800 Ahmad Byagowi wrote:
> Coding-assistant support was used to draft the SMA and DPLL fixes,
> reproduce the reported issues, develop the local regression fixtures,
> and revise the changelogs. Patches 9 through 12 address findings from
> the v9 Sashiko review.

Sashiko didn't ingest this for some reason, I kicked off a run manually
and it looks like a Christmas tree:
https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219143319.46964-2-ahmadexp@gmail.com

IDK which of these are legit and which are previously reported.
Could you try to extract a smaller (6-ish patches) sub-series
that'd be closer to merging from here? I'm worried we'll never
converge and also about the token cost of re-reviewing these 
10+ patches :(
-- 
pw-bot: cr
