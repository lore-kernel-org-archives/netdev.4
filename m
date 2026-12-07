Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658845;
	b=x7tAlpE2Jm9dC8ULMxhUM2vyrcjfuN7e11zeKXYbsG29Ac/mBDon8ox2ZsGO96FlKpjt
	 9P6Z+J5EFmQ+z6RkupT3rUxD3ROZ834s+NCMjFFylZ5B0mCfCOUnp7mbbJLk8XOcRsqsh
	 LLHcWU2MccMdOPkgT+GpOKI/6bY28rplPMHXUYIpW2lRp075vrjV4bE5ynDxfsKHKHlhF
	 eEi3NGBCsQYppHG1hZ72D+CKFV/iYtt7ZX1iKerK8VeQ7/bMRUf545mFIxGUk+axSON1R
	 XlSa4KTXUV+H74VWgjr5hSsmTnN0gi+1NMGJmIxyJZn7R+9oWFE+FPHJ79OECDjxhKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658845;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Hp3Odf+rv3nIxj/hxZqZ91aJaTdMB8hFH1pRYJtvj4A=;
	b=IxcoZF77KiKIcZB4kt6fjYlxwYlEYVG3PevwyAIfGTYRi+i1VN4Ptak91UTBir1xOt05
	 PX2WUz46BZrAJUfob0d6eRplgxKMiI5jEADarmLJ5CeNoeRqzKs4MIZ+ZjEZBAgvHsHrv
	 Y/LCLZAxfRcM727fgXCzAXIUqviuI2Z7Xlf3Hc7X0t2R9rSUJT7IHx+MaHVJPeCzUDxJG
	 bLLSca7jivo3RMdHbaJzzyn25e++Levb7WiAvs8R+7tY/j4IlnoI1bX+XrCCEgeZAzkfI
	 OslaCT0Hi4VwygOpD2HoBKMqTWLs7LkqguDkKM7JIa6c+nfCSaAHtHB/NGhkulycXYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejnvTO+K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A52F606A333
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 15:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejnvTO+K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B9091F00936;
	Mon,  7 Dec 2026 15:54:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658844;
	bh=Hp3Odf+rv3nIxj/hxZqZ91aJaTdMB8hFH1pRYJtvj4A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ejnvTO+KhF8UQtYRGdy/G/+gQq7vwkA41lhSIpIDODvPURGJkKRHwMMY+K4bxj6mj
	 HoHwES7NdNOffCP7PPs3oXwiE/GrkFJ7cjeGOqPRZzSjI+cleIBK5JC0CUjok9RzZ+
	 R5d0zUmIM+Tj4usOdQqXNoamJLCHP8msL2DJcTmXRo63xgLIZKXfiXnnmhjXB1wKRW
	 48mNIXK6nX6YyA5QAvLkMCgylzcwGywM+4fGb50TA0npHfcVaBzMqm7Qz05qNq0YCR
	 WWwJrWY7BJD35z6EeOE5gFvQP9Cq8yasfYsaHaOkdJ+BsYxtP8gb/o5icIh1RNQD7O
	 NmI2FICtC4ItQ==
From: Mike Rapoport <rppt@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Amir Hosseini <me@amir.fyi>
Cc: Mike Rapoport <rppt@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Muchun Song <muchun.song@linux.dev>,
	linux-mm@kvack.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH v2] mm/mm_init: don't shrink large system hash tables below low_limit
Date: Mon,  7 Dec 2026 17:53:57 +0200
Message-ID: <179665882999.3554486.13996662906728025130.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202-mm-hash-low-limit-v2-1-44a8d2426acd@amir.fyi>
References: <20261202-mm-hash-low-limit-v2-1-44a8d2426acd@amir.fyi>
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

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Wed, 02 Dec 2026 09:59:43 +0000, Amir Hosseini wrote:
> alloc_large_system_hash() takes a low_limit, the smallest table the
> caller can work with. But when an allocation fails, it keeps halving
> the table and never looks at low_limit.
> 
> UDP and TCP both depend on that limit. Commit 31fe62b95866 ("mm: add a
> low limit to alloc_large_system_hash") added it for UDP and dropped
> UDP's own size check. So if the UDP table comes out too small, bind()
> to port 0 overflows a bitmap on the stack. TCP's table_perturb always
> uses its full size, and the first connect() writes past its end.
> 
> [...]

Applied to for-next branch of memblock.git tree, thanks!

[1/1] mm/mm_init: don't shrink large system hash tables below low_limit
      commit: ac7c811188aff9c65e9ae64d876a5a7146e26fa2

tree: https://git.kernel.org/pub/scm/linux/kernel/git/mm/memblock
branch: for-next

--
Sincerely yours,
Mike.

