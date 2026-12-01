Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094698;
	b=NfKuZy1kVhwZpeSo/DrMi3OlJFCLu82b8seR6C4N+zic2TUPjZWkiHnzrUILEvFscnAj
	 qAMWT0yqRpQMt/FVCx9W+KeKQTRWi/77IrU2R2jlqm9Y+TIQ/foyORtI9LJO1DTkaZOwC
	 VD521Z7oj0XBCxZNyOvx8Ih+uXZKWt9NClBHIPATrmUbOqak01IpRf4UfIQ2jj2WkLRDt
	 OdCuvobK7eALFjsBRxN5b34d1377Y2/cY9EujDjVyls14eCPiY7R+sg0qAgGEhb5AQsG8
	 ndsBYCikmUHVFE+WutKOxuue/xNO2RcgglhLv+LMj9CaoMm7Kn6+ytZpJFWP+gwaTjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sTHoLR2ABm97AlPHEbftBbhGMJWmJqXNDVJUyBF9O9U=;
	b=QkfYpEidJ63R+fipu8oHEj2xsVk2UZGJqSkd6tKPVxB+UUiBivIPATLh+w3Et4baQO6i
	 nZ6kC2eJ/CPrw8UxQ29vZ4Yh8/h9d3Vq+gFd1e7AuHsVKu7NZwqRIy40Zz2g7CiwBhiyq
	 2dj0Dek5d61F6SgATw1l/bECPBOfamOalZygHCooNdSN95Ijgs6HtWIJSM+d8WCvHH65D
	 tRjH/FEL8nBLE05t1SiKPVgbV1+iXiDn95DJwpRD8dXT/L+TGH9OluFLdR/K9v/UO8y8Z
	 OCU+S0Iz7wIcE+YE1bIXP/Dug7wFryRVAyiinUI3hWJHFeVx4fxzto36jZMnU/87Dvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DiHLztK3;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94482606A69D
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 03:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94482606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DiHLztK3
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38644aedba1so19028362eec.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 19:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796094697; x=1796699497; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sTHoLR2ABm97AlPHEbftBbhGMJWmJqXNDVJUyBF9O9U=;
        b=DiHLztK36lfHJn0gT7/AVl+8hbs23Oog7oOczHxpThW+ZOQfrUfpcm3imFNuGjr9Fj
         JLtkilBH7lg08RoKSF1BZtnDGmolYnSnGu8HlnEAqSd+2jXrL7qAwBpbbw85x2sV5JzL
         QP2DD/2dm0NYMTRFrqg1SjiTzkBTH+Fzew0VC6fO4MuJCReQ7qhOIP2ahrUQDBd45MLA
         VSYP7nSLiIzNjSeLfNxjtyqr0ZkT2lQg+daeWeV2dSVwa+Y3ZKGYl56OtKvYpxln0jmV
         9cS15+4rig7/k/1OY9bjqIfZ5WbHTN/6lmkfUju71mJ8fmHcALoZal93aCoYSha3imZ3
         uBsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796094697; x=1796699497;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sTHoLR2ABm97AlPHEbftBbhGMJWmJqXNDVJUyBF9O9U=;
        b=nXrAcu2yVHi+FZCEf9gOPBm19165T1E/8dCEVfV8AIZac+i9jkzaID5V74OZeWMLIX
         IRyRWzWtaXyIeXil4/otqWHAOn1PLAmFFgghxRSnM+wOi8iR4CV1Cy10LeZbVZ5O6CRL
         FNfDRwGwAEfQS+um4rWjDNAKtV92cwJMtct4dZxXXrts64lJcRZYKSmNk200phCZ0iOc
         TJlA79cBiT+r856HV3B0cEQ1/FsoKe1UxZrSAKuM+LL5wfTx6kxdZ0fxWCXzbcwP2Ity
         CdD7+G3iiDYdTYWJTzvz7jaWCkHFQ6MsPFfKWgN4VrBV4AoBe+TzyxNU9tHAoe0p4wJ6
         IWyw==
X-Forwarded-Encrypted: i=1; AL+hErE5hTtoiPDuKylkwNE/xR3TNYcWOpTnoiBhWQChcVS/QgHh0EV87wjnhyysi4HDvF9wuppZTTg=@vger.kernel.org
X-Gm-Message-State: APuU4Z81ewm9cPPOVO/Eh0TPas7NPv0XFyy6V8Bv8DabqvEfiaLu6Tgj
	Iya3avYQhxqLanU4u+zS/T3wYnBPl4VqewUrNKkipq3FbmXymdysdexo
X-Gm-Gg: AZFdTZcBTBvU4iUS94GrDojVhw0J220Bu+qG9NFMOwF926wzGnwtUay7Ao21Q/aX6QT
	kWvTVcahI5YzNySRZrKBN5d+uYFNrM9ATjcMO4DhjkvR5WQiWm9UxBhRpvZ4KNCqsWO1d7Gjp9A
	JcObHbdmIG+vw4pgGr9YZm689UYxC9eaKp+it8bBkMQGGgGe1VE2VlrnDkuHO1hU9vz4FbQjFcA
	dgHyPWR4QAl/7Jl6yOcBb383Es8o/mIXeSlLcQw+CPeS5YmBV1c05buvt3GuZT5f21fVTJ026Lh
	Wnbc11PTBdrf4zMLkLnRzOFbUVzh9a/vKlt3Dqa2UZZLE/t73figpzBHC2a1ltMU82/fFS0Rrna
	IP3mzKzT+ikdW8+KnA4Gh/10GtdD9koap7o6T+4s0dZMcv0PwwdlBmY5ZDFyg/TGUdJhJ7TR7tm
	RgSPGFdKeEDrW/Mplh11R2Vjp8ro2eEDW3VqfQnJnyZVYcOF+C0pqA6P0uai3dA8wktsZ1DPRQk
	rZnC5fqbH1hjj/Jr2Tyx04ZvM7Vfw38huo1u9/Btoa7rjnrUVCMOBrmWm6+bR/lz/eG4osXJZ51
	L71/7bjwBuJqtGRuTY0/7QZuKG219WFw9/wj2wZ4txH+ACwLGPU=
X-Received: by 2002:a05:693c:88d4:20b0:386:a8de:2bfc with SMTP id 5a478bee46e88-386a8de2f67mr26830051eec.6.1796094696625;
        Mon, 30 Nov 2026 19:11:36 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:40::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm127206450eec.10.2026.11.30.19.11.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:11:36 -0800 (PST)
Date: Mon, 30 Nov 2026 19:10:42 -0800
From: Narcisa Vasile <narcisav.kernel@gmail.com>
To: Michael Chan <michael.chan@broadcom.com>
Cc: Simon Horman <horms@kernel.org>,
	Narcisa Vasile <narcisav.kernel@gmail.com>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Coco Li <lixiaoyan@google.com>,
	Stanislav Fomichev <sdf@fomichev.me>, netdev@vger.kernel.org
Subject: Re: [PATCH net] eth: bnxt: split TX buffers that don't fit in a
 single BD
Message-ID: <aw46snj/q+WQd4k4@gmail.com>
References: <20261119223854.3050-1-narcisav.kernel@gmail.com>
 <CACKFLinsQ6xLQMN9d_ZC+gy7S1PvXp2X6AXhwsMvqAeNs8BQ6w@mail.gmail.com>
 <awInrBIuavP3Z824@gmail.com>
 <20261128142952.GH31322@horms.kernel.org>
 <CACKFLikcBhsddeFHxAZyr9gx06KfygNgfaa9nCEUwLPuLB8JYQ@mail.gmail.com>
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
In-Reply-To: <CACKFLikcBhsddeFHxAZyr9gx06KfygNgfaa9nCEUwLPuLB8JYQ@mail.gmail.com>

On Mon, Nov 30, 2026 at 10:32:36AM -0800, Michael Chan wrote:
> Sorry I was on PTO last week.  The patch generally looks good.  I
> slightly prefer removing the defensive check if it can never happen.
> Thanks.

Thanks, Michael! I've removed the check in v2.
