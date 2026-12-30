Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650340;
	b=u3vKr1N0aX4RFEyeAFYrUPvdaa7WS2g67staSUt6pp6+IBbnBgEHEV5l76qW3NCMcDw6
	 06F/ZfCSH0BXwelvDxHWzAkCF8NkAbEXGx+T1FEgpYzDenJKx0ToH+n7JQ6hWzHFV4oO+
	 9jCtnvyfCzXik1WO8R/QlEBWkeaFG3MaMT/MEd1GG1LtpTFD/UeROadHAJwI2+OdtInxD
	 Cc2bwlntSHuqdXhNmFqPd3gDJAGZBbosb2gQIWunx/j0VXmLu1QA8ApUK3WzzHlRDLvrf
	 KvOY6ny6npEGW4lPVTkEg1so+WbYt5pgXFaX4i6nCNXp0ZHF25FAnb4bvVnLt02abcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650340;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Cy9NnCHHwAWZn21ZcJc+QmpNCpYemDRYS6G/7Gl+sMg=;
	b=GdSSfjaOjOdUcJlaOYMBDvjbOVJOCbnVqMrTSmpHSkvFvMOlN5Sjf8bZNFD1zUGqlArr
	 OGwTsWs5PKs4PksX4Z6IKcwpc7Y4F/x0/WV5vfalSw3LNVF0RhhbDLf5sQQ5bDVYpTWfh
	 fNGYIWoKiKXZG6C3FStf8Uc4EZGqtY+AfwcPiMqJA0bdSSfDT2ndmLkawQ7jqsr+9Qs2V
	 if8wVE25EgUg7j7ZvCwoE9BngyzPW/Smmu7M04m1bKbuUd3b9v16Bg3f5wdKnIxFBFoj5
	 ReY9MzOBIH7802ryQq6xbyyk13u+EYoMZvCYM3xxD4X2o9uozfeLsXy/7G6LMkeHnTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APBgXTdv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C385D606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 17:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APBgXTdv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E3A91F000C2;
	Wed, 30 Dec 2026 17:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798650340;
	bh=Cy9NnCHHwAWZn21ZcJc+QmpNCpYemDRYS6G/7Gl+sMg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=APBgXTdvab27i103/LM/aunDXZpLsfywhJdG9N3S4Vh0oWbAA6wC2yqSkW7n026Ko
	 Kx/aZYthOvUTFSc86yXNizCqnHZsIHsIpMUSjrUoMym9WPnl+mwcKudtBMOF3g2LaD
	 ODI+rbEl2SHU2PIu+7Aq/5RFGOBJii7R5FfnhjBP4vxLDEygxEI+NW7kaggUGBCxnm
	 6XFpb44EIwAfmahzfuCrURdzIqdBltJNg+DZYwSWYPVPSqXDoBzv2UyDTVQeRNX6Ea
	 2HMF0+nmcWtgL92074NUQu/TY9UU0O6O0bKN7OTO3tK1hAhIxjx8kZ1MI2lgUXr8q0
	 5LJ4EEhByu6rg==
Date: Wed, 30 Dec 2026 09:05:39 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Joshua Washington <joshwash@google.com>
Cc: netdev@vger.kernel.org, Harshitha Ramamurthy <hramamurthy@google.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Jordan Rhee <jordanrhee@google.com>, Willem de Bruijn
 <willemb@google.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>, Matt
 Olson <maolson@google.com>, Amaan Cheval <amaan.cheval@gmail.com>, Ankit
 Garg <nktgrg@google.com>, Simon Horman <horms@kernel.org>, Jeroen de Borst
 <jeroendb@google.com>, David Awogbemila <awogbemila@google.com>, Catherine
 Sullivan <csully@google.com>
Subject: Re: [PATCH net v2 0/2] gve: Fix IRQ affinity and preserve user XPS
 settings
Message-ID: <20261230090539.1ab6fd4e@kernel.org>
In-Reply-To: <20261224001915.287248-1-joshwash@google.com>
References: <20261224001915.287248-1-joshwash@google.com>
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

On Wed, 23 Dec 2026 16:19:13 -0800 Joshua Washington wrote:
> This series fixes two issues with IRQ affinity and default XPS mappings
> in the gve driver:
> 
> - Patch 1 updates IRQ affinity setup to only assign online CPUs and hold
>   cpus_read_lock(), instead of potentially picking offline CPUs.
> - Patch 2 moves default XPS setup out of the soft reset path so user XPS
>   settings are preserved, and aligns default XPS mappings with the
>   NUMA-local IRQ affinities using the helper from patch 1.


Gotta say, this is quite disappointing. Both issues should be solvable
in the core instead of pushing 100s lines of code into every driver :/
In the first patch not only are you not using the preexisting netdev
infra but also not even using local spread helper. The local spread
helper has admittedly stupid behavior of wrapping to local cores,
but that should be fixed.

Hope someone finds the time to push this code out of the drivers 
at some point :/
