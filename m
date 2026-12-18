Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607409;
	b=BBIKEON1CgIi36i1dI/zqtw7QiU4VbZIZm9Un0UtFETPyBtav6+PNVSaZsED8AY0eS8J
	 W1E2G6wq2dWlZsL2Bb61kZloZscb8hB/T48vZuR85NxnzpAM+AnaG/YCbmsEZyPIrhi/B
	 GAF6r/8CtrXRCkqUPeb4d0HOkPSkZDOwZ2xV6l9bVuQiq85F/vc5zd/BezICyPNedYkA5
	 eHtqqd1ZLbP/UgzKPQdY/++wMS+5AVwS3ROen+SzNsuzWdICl9uFmBtfuHYpPz2sDjFOO
	 bYPb5QSmnVE3JAUnadTteHypUe6dj3pBjvtLypbBHd3FupttFbViawuKECOkl/5au2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607409;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4r0H8dskSOKlAS3yLD0nb05lwPRfgdTtlIcLWSEjTzw=;
	b=dzVQ0AfJ4TlvBvSis1V3/FB6MnuSuxp09m+VyT9I5RXFNA4oO/VfxlEY60IeFZva7tVz
	 S2CpBkSyS1Ol5NErDzicKa4HFxD+aoC0yT0TUX0dJEa+jMA1asqa7Qq+FbmP619ssKgKq
	 teXislFOsF2pN7Xc947I4vYa2vdSE0YPO19qDYfBkT7VdjuLiAGzpN3Sbv9zhdk3ifLdJ
	 BVzgY72MxE/ocQJ5OyTq/phbfWRnrWbMjpe4RRbrzt8ybS5Cca/ut6xfo8pk2Eu746ThW
	 wpwCjQhv7PIu6L2JvOhdWWTvhZ66/UDaBX5E0IEWPyKVpPXu2e7o/XeutVBmqeRtnMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQlHQEY+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B76606A33B
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 15:23:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQlHQEY+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 867001F000DB;
	Fri, 18 Dec 2026 15:23:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607408;
	bh=4r0H8dskSOKlAS3yLD0nb05lwPRfgdTtlIcLWSEjTzw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=QQlHQEY+8Cg56hXyJoKX4cUpQb0minNxeTGzU6ZqMfvRYO9+xDfZTYynvIzhQt7zO
	 1KEjERw7pfzdaaPqvzwm8uus3I7uTkdHcsZDHFXWUHZ5aVJPaIdJSFwieA9EqYuLXH
	 W6T359GQm9WgVpMynQX+YAQ9QP8hFq1H+pNlqLU6l48xauJQQxTF2jILWJjsaZwrUa
	 nSf+CcDhBaGCuT6965+BFSBAUPHjWPxinHj/vT/cg0rl//0ScFFNOvaXrfTWfrIB2o
	 3bl9poh4qpHxVw+msoOBk6WgLbW+qPShw5FpKoJDEWJNGSybXJnGYTjigoPQZVJtX6
	 eUxcKhzVVvEjQ==
Date: Fri, 18 Dec 2026 07:23:27 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Rishikesh Jethwani <rjethwani@purestorage.com>
Cc: netdev@vger.kernel.org
Subject: Re: [PATCH net v7 0/3] tls: fix device-down socket lifetime and
 offload state
Message-ID: <20261218072327.5d2406b3@kernel.org>
In-Reply-To: <20261126014327.1638133-1-rjethwani@purestorage.com>
References: <20261126014327.1638133-1-rjethwani@purestorage.com>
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

On Wed, 25 Nov 2026 18:42:41 -0700 Rishikesh Jethwani wrote:
> This series fixes a socket use-after-free and incorrect TX/RX driver-state
> handling in tls_device_down().

Looks like patchwork archived this series because it wasn't processed
in time. Could you please repost if still relevant? some of the
maintainers were on a vacation so the patch review queue grew to 
a crazy length :(
