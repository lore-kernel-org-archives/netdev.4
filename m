Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.92.8.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237954;
	b=PE3ewlBZ8MGomkKou+IHepUk8CmRgGEI8IIlZ/sXmBx4D3dTtektrIdeMskxZU78eexL
	 bJ4Yz0tUcYZXonqIpIkr0KyXkupU2L3JYTDaVPYfBzj0PNlQ+VkocnjkD5R9B1cvPpjAe
	 uw0M0hLBngXCBg/3NdCuhRcd0gu090i0B1go9R6hgK5hQZwIo1ejgWMEYht0u+M6hKtXC
	 xTycNDxvc2yk83piYYMrjR8y2OyE2+MDpAn5foA5+SgxH8iSd3bY5qwa1S/NkBEjMRlD4
	 6tiCUNYzV5DvvmyOiAUYGXIIMxzKigZ++nNjozyFRAbSoB4xlqzztPhS5PImKxu1DGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237954;
	h=DMARC-Filter:DKIM-Signature:Received:References:In-Reply-To:
	 Message-ID:List-Unsubscribe-Post:From:To:Subject:List-Unsubscribe:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=gWVdaw6PcIP+cmpmbFpozgT0xfjShf+gdDQin9jJHgo=;
	b=pk3AjX0TGaSBAx9cczEjMhdgoitjz/hvngpOInN5Q43X9VzJ/79B0d5vBUg5zJjRq6Uc
	 LdpbZTlBOyrzaRKVMMAusjhbU1xDu03XdJ9I2IxSsuWTSPVFb6VF9pMZwr5dfzzl5FVJl
	 aQz4OZqV66D/8IBJBRLY8mBFaFzDnFMVav/SfLpCR5DRzE/mLEMYxLbZsR7PdqPe8iEBq
	 G9VmrxQrrE05TP/snYUu2kD4jIcdSKoGZrAftk6N4FoTA8JPO/4lshV/OoGX7vN91Fdx8
	 UjUKEVruU9zLIo/9mOqZWGmlZuFd8/OMDEnSdH7hMXjh2Kazhixjeo4cQAUpxp0pr+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=planestimations.com;
	spf=pass smtp.mailfrom=planestimations.com;
	dkim=pass header.d=planestimations.com header.i=@planestimations.com header.a=rsa-sha256 header.s=202505 header.b=TmdROVOn;
	arc=none smtp.remote-ip=45.92.8.66
Received: from mail.planestimations.com (mail.planestimations.com [45.92.8.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE32B606A322
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 18:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE32B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=planestimations.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=planestimations.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=planestimations.com header.i=@planestimations.com header.a=rsa-sha256 header.s=202505 header.b=TmdROVOn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=planestimations.com;
	s=202505; t=1796237946;
	bh=gWVdaw6PcIP+cmpmbFpozgT0xfjShf+gdDQin9jJHgo=;
	h=References:In-Reply-To:From:To:Subject:List-Unsubscribe:Date:
	 From;
	b=TmdROVOnSQcrJvije4GJ9tnrdlJN8lcJceF6fiyT3aEpDKRVuceOHrf08dYn2NNxT
	 t3yCK3uE8AEySTdxyPYe00+RyTt9nB/w8B0fNAdxoiseQ1lNBTAPUMZP52mfQCtbAy
	 20FjqAWQrNXLY+eKs1vWN8hOv+bE2gc9oXrrAeNlSE3DI2DOpJM4Eo0li1QXuTh0gC
	 GIi4/BH9qxERlWWPYldHU1MXgobYFgiYr568bT0Tji+1bongQPzIuDKgIHDIwMxNnd
	 tGGIzdQ9//87iuOtLSgdZ1/DDvbVrYyT5qo9acGkqskJ8L7sceq6WlHafYeFD2qjfP
	 siBT7ecNz+iig==
Received: from [127.0.0.1] (ec2-3-84-182-15.compute-1.amazonaws.com [3.84.182.15])
	by mail.planestimations.com (Postfix) with ESMTPSA id F1CFA501920
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 19:59:05 +0100 (CET)
References: <31587773-4622-48b8-b41f-fdaeaff202b1@planestimations.com>
 <d88599a2-3397-4dd4-af60-06a38ae52d64@planestimations.com>
In-Reply-To: <31587773-4622-48b8-b41f-fdaeaff202b1@planestimations.com>
Message-ID: <501cfd3d-80ef-4b11-9dcb-dc94ab439510@planestimations.com>
List-Unsubscribe-Post: List-Unsubscribe=One-Click
From: Jane Wells <janew@planestimations.com>
To: netdev@vger.kernel.org
Subject: Re: Comprehensive Construction Trade Takeoff Support for Your Next
 Build
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 18:59:05 +0000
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

Hello ,

Just a quick note=E2=80=94we currently have some availability for =
cost estimating work this week.

If you=E2=80=99re planning upcoming bids, =
we can help with full trade breakdowns.

Feel free to reply if you'd like =
to get started.

Thanks,

Jane Wells | Sales Representative
Plan Estimating

Click Here to Unsubscribe
