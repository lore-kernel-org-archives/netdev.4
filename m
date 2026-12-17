Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507406;
	b=nZHMmBxdTWrHNegIWQlXEWJ1nM/us6KbmBNeCur1WbsskS0bpe1qsba7soTCYGyVcLn5
	 f5O0mnFnhHOL9PxlXZAyTNgSrbDHxIZ39I1OFcyAwr0WGrdxzLCr4v0Rk+dFEiwZKSACA
	 hJiqgyuUikbSBQROLkdytwLOlwwMBPsu29vJOkPyF8ihHld/KY2rT9NfjONrW0W/FP5dR
	 +UDBhiC/VgNOwA7WQXPY9quLJ5sEAYBiCW+o4daOteqAgEOoUFHWsXgKCslFyTFvC7O/t
	 C6y+Xo8sysJaZHhIXinYFHNW/IqKTVgJvB727TM/SNtf0S/QzON84IlQmbfKrxVGZtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507406;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lrNP+yMEQA+D2io4STbkKp/UevXZXGspM6HZrOIEA2E=;
	b=2SJfJi+xAqKcabSVfaS6Ym1PgwwSe9VoqMLgHunRZyUaEyK69cSyhgTHawnraEUF8JSw
	 lhR1Key+vO+gP+iiRfcb1w+5EwVObO2zlvyyRamoI3xC9fU4SLOMfjbydsE8A/VNyQcHV
	 7cO59WibIW6uIh3iJ3RvfxXfsaT4HUzVHoFLBbUQFVmQanE6SkFgIpa8RnZi/Er6ZV2sx
	 zA7mDaRbAOqikwyBXt7IVjR8tOSsIHcv/2JUV1lvXVXgs6p+wqMgdIT72lrD7cO3IQ0Ta
	 HS0/vdpaPj+N4+0X8eiHH5Eaz1JbWSL7ytpc3ELHoDEvYeegaHVOq95Pj2tJD8Q7hMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gu5MpLkf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F949606A32E
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:36:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gu5MpLkf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D3381F00936;
	Thu, 17 Dec 2026 11:36:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507406;
	bh=lrNP+yMEQA+D2io4STbkKp/UevXZXGspM6HZrOIEA2E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Gu5MpLkfZ3UtjKirwMdsL81xsdyrvtfTHX2SQbJ7IqxZVAjpUaaf9PnvJTUpTot6o
	 9MVV0wtPDTnzkGeOcIkuzaJsQcRVP49YcqCX2bgvlCW24yzTOInr3kU52aHKtzAkQs
	 t1Jp9qg9OHD1WCx8fDR79K6JXWxaZamYsdBRHu6r9WHBCalyKWgVZROnbb0c1IzvX+
	 rwlLfUdS2cru36Hjvfm36HT5gJF2V0PRx4HEXLl0T+BXJW2PGiE+fDLVm6X8XclaoZ
	 k5UuRAVeKwq8hvQUxP5kmDaJs/Pj++awijq1pn9oaY3vdTaVUEt7QjSrQq11eSo4Qx
	 yJb4HJe0lD8pg==
Date: Thu, 17 Dec 2026 11:36:39 +0000
From: Simon Horman <horms@kernel.org>
To: Arthur Kiyanovski <akiyano@amazon.com>
Cc: Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
	Eric Dumazet <edumazet@google.com>, Paolo Abeni <pabeni@redhat.com>,
	David Woodhouse <dwmw@amazon.com>,
	Zorik Machulsky <zorik@amazon.com>,
	Alexander Matushevsky <matua@amazon.com>,
	Saeed Bshara <saeedb@amazon.com>, Matt Wilson <msw@amazon.com>,
	Anthony Liguori <aliguori@amazon.com>,
	Nafea Bshara <nafea@amazon.com>,
	Evgeny Schmeilin <evgenys@amazon.com>,
	Netanel Belgazal <netanel@amazon.com>,
	Ali Saidi <alisaidi@amazon.com>,
	Benjamin Herrenschmidt <benh@amazon.com>,
	David Arinzon <darinzon@amazon.com>,
	Evgeny Ostrovsky <evostrov@amazon.com>,
	Ofir Tabachnik <ofirt@amazon.com>,
	Gilad Ben Yakov <giladben@amazon.com>,
	Yuval Sarna <ysarna@amazon.com>, Shai Brandes <shaibran@amazon.com>,
	ena-linux-upstream-maintainers@amazon.com
Subject: Re: [PATCH v1 net-next] MAINTAINERS: Add ENA maintainers mailing
 list and drop David Arinzon
Message-ID: <20261217113639.GQ192805@horms.kernel.org>
References: <20261211010400.9335-1-akiyano@amazon.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211010400.9335-1-akiyano@amazon.com>

On Fri, Dec 11, 2026 at 01:03:58AM +0000, Arthur Kiyanovski wrote:
> Add an ENA driver maintainers mailing list alias so patches reach the
> current Amazon ENA Linux developers, not only the named maintainers.
> 
> Drop David Arinzon, who no longer maintains the driver.
> 
> Signed-off-by: Arthur Kiyanovski <akiyano@amazon.com>

Reviewed-by: Simon Horman <horms@kernel.org>

