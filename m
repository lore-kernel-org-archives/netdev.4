Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798419892;
	b=Garg6HS/WApUHIYzVDXdMUOktBgTK1x8bZRkQZPgGDq2Z9oeUDyy4GTgoPnr2z5hRaB3
	 84O3167ec4uBk2fGvZeQ8iGS1TjO4c0Y7Lm7yFfAIEuas3Bl8QLZJRZKYTfFbEMLX8R92
	 tOz66Yilpg7BpF+CWyGxvNUH3ePsczmKNyUL2rE6PKjRGTnxE70zno8G8ORL4mzYHJJRP
	 VuC0NQq+n/kyP1IHZ2W1FXRwtipIfxr5JplJ/pasOBMACUh2HQTycxoVXsJI58pHLMovk
	 P0CsNyxaGDM1E8BkhODbpHROM0D1JsANMUlTBIkFmnDsEjYCyWAyduWkqm6vrjUcNKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798419892;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=e9OM/qUME9Doew7sVUP8lRZfdHmynVr4D358Qvb7If4=;
	b=UKCDoSjwdMiOZiGf7gqJ81sAkh5i2qNV1Gi3dgIYS/EcTcLg7TNmNkKRwp+XqxzW9dJa
	 mHn3ByMRrXEpi64ngWltjrf0xQYJPyK/QV3KYqftKlGzm5w83YvcVn8RxAG4/mCz7Sztw
	 qrxpGDtZTAQqRvWY6HbFj8uFq2PNvL0Hegbhl8MTJve45Sx02nShIhukadglTq9y94Jzd
	 QGmBgF8Ks+U/MBpddvqNTOuAFE71PrPP3lsIzcUOuoTxDE1uj8IhIBqqBTJHi2U1ZskNj
	 gQJoQk+tJUELKjnS+gqmwxkXm9PgcKfvfoQZV0GwTZwRf3KX0ygoBVCRDOynq+Krkgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ak6PjdzQ;
	arc=none smtp.remote-ip=95.215.58.11
Received: from out-11.mta1.migadu.com (out-11.mta1.migadu.com [95.215.58.11])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F91B606A32A
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 01:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F91B606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ak6PjdzQ
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QB85T4HZFKvrs55pyL+LDc2JpZno10ALnAtg0wTRkfE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798419888; v=1; x=1799024688;
 b=ak6PjdzQ3U00CbzZJVbSGNfkpaZhNGkrBAClQiXZdfsrU9fPV5bgu5K3l9S9RGHSuueG5E5o
 N8YkVebXFfWdcasZI/U10HnTELHt83bN+koo3qHSZvbBg3J7+L2zPpxHJqBdTunKIKuM9pJDkFi
 ebADNK6B9iqbW6rhj+0xDOTI=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 3e395defc176155a;
	Mon, 28 Dec 2026 01:04:48 +0000
X-Mizu-Trace-ID: 3e395defc176155a
X-Migadu-Flow: FLOW_OUT
Date: Mon, 28 Dec 2026 09:04:33 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: qipeng ding <goodmandqp@gmail.com>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org,
	shuah@kernel.org
Subject: Re: [PATCH net v2] selftests: net: propagate arp/ndisc test failures
Message-ID: <azG1oSQahBmPV0GE@fedora>
References: <ayx9Xleg8a1r-CaI@fedora>
 <20261224065001.652-1-goodmandqp@gmail.com>
 <ayzgm8O3v1Dr4KZn@fedora>
 <CABgadCsBr0j7agu0NhYUuxBubp2uioK9xDffN-goWhhqSPLJuQ@mail.gmail.com>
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
In-Reply-To: <CABgadCsBr0j7agu0NhYUuxBubp2uioK9xDffN-goWhhqSPLJuQ@mail.gmail.com>

Hi Qipeng,
On Thu, Dec 24, 2026 at 06:52:11PM +0900, qipeng ding wrote:
> On Thu, Dec 24, 2026 at 05:06:35PM +0800, Hangbin Liu wrote:
> > Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
> 
> Thank you for the review, Hangbin.
> 
> I also looked into the two medium-severity findings in Sashiko's
> review of v1. I reproduced both on v2 using the actual test script
> with mocked namespace setup and external commands:
> 
> - With -t 'arp help', the script can return 0 after a verifier failure.
> - A later setup abort returning 4 (SKIP) or 2 (XFAIL) can mask an
>   earlier failure.
> 
> v2 fixes the original false pass when the test cases complete
> normally. A candidate EXIT trap preserving an already-recorded
> ksft_fail produced the expected exit statuses in seven isolated
> checks. I have not run live namespace tests.
> 
> I also checked the v6.1 and v6.6 release tags. Their versions of the
> script lack the lib.sh prerequisites, so a backport would need
> adaptation.
> 
> Since v2 already has your Reviewed-by, I would prefer to address
> these remaining exit-status edge cases in a separate follow-up,
> unless you would prefer a v3.

For pre-existing issues not introduced by this patch, I agree to fix them
in a separate patch. For the two medium issues reported by Sashiko against
this patch, I think we should fix them here.

Thanks
Hangbin
