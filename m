Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870915;
	b=DD0rIg3UXL2e3jMnPOEfo6TvoidARi73bsOXzFg0HuypvrXfjFMyOsgMKuhjqjhj1AZn
	 /2zPJ2a8lmKjzoRS6tzlOKgg4Cz0sYX11bdYKpIY8MaWFVLyAb9B2/CFV0qAa4xGQCzx8
	 zhdv9fc205NpgbGspBmt+Eoo/0U/ViZKbI3ejCIDLdTSSp/e26zCtjQcjE2Aq26jD0yE2
	 HkG8duGWAvGHbJXz38jgeV0I3U34ml9PCHgIO6xjiqY0QkA5nCss5uTuBkvgfjKmUk7c0
	 BW/n4ZZcsTVOMbT4iN5dO2ZpoqOFDrx1/siEc+vBQGJ7wPXPvd31jvn/OKSj9jgVS2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=upUMfT8DbOBTQCuDKTsNk8jms4yW2BPNkmNOl3nnfzw=;
	b=bOq94TwslU9ZhaYDjkgPjpmxx3TPupF2mVwEq8rxHDDZMo+MofpNGXMDagUhTv+l0VEU
	 PDASutWOX/WGQsDsEZUDKp+WDAC8NKWGuk5fO4xANePuLohqNLZTkvJrkcGw09T3M7I03
	 XhBWd6dzevpdwJxZAzeF3jmqVQiX82WEakKxKQf0oztZzD4jmUggjHUrH618N1IPqP9ai
	 KFGzRAQ0bEcUe3Im9pBYhC+YbgGxpxsXAV4ywsZUHv1nd30xnd5DVVOBF752KFceXEQ4Q
	 zoIDMmlKNZHvI3ka+Nk2cVnZ2GZxpn+keFOURf8AlzIagdERDBjjbUqqPq+az3AEkyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDxQq1Im;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E54606A687
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 16:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8E54606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDxQq1Im
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f0389a4086so2683185e0c.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 08:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870914; x=1798475714; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=upUMfT8DbOBTQCuDKTsNk8jms4yW2BPNkmNOl3nnfzw=;
        b=DDxQq1Imx41Bn2iCSc2GUZ+CLtf/twwwu0IK+RIIeP2edqI0FB7faG1K+rxlRpa8wf
         aIUlVbgm+uO3o31vtJhPng6IA/m9AaAGklCAQJk0iqn8DJnc+HcYuVIY5gNxv9+7PYGA
         Ryh/SKMRNH/EipJr+Wd4K7XNabqeqDiQLJa0FMWIIQ4ijWMEafu2mpS+jgJuGW+RyK3W
         5PnyDPHo0Rpb+5Dt8OA4DuFxIOTVIuhVyB5kHPcZ6ZvkAWcWBJck2V0vX6O2NHKgs+u+
         zSIDmb/I9QJajJnlsyX01x/heu/QuJTURZ37pkdrtNwhQsENmTXBzVns3rjGDo5fMoYA
         aOyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870914; x=1798475714;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=upUMfT8DbOBTQCuDKTsNk8jms4yW2BPNkmNOl3nnfzw=;
        b=buCmgH0C1ajVSDovtS4PxXejKfwEHBjBlJN41ANy5nR1AI2dlTq2cyH1Hqa0+rNSA7
         9/cfXdJlDqqPq2VEdPlmX93BCW5qwoRrWAk7YwYKeGXChUKTegtbVnJT4PcvoUs75+uv
         wElNgsCNLzqHPA8W0PsY2OZJojLq3do6qs9mO3ae/UL+hrJLKj1bRVGDv19Rh8P7c7co
         xWK7rooH7VGzPvycSgtJpoEoyhggiPp7PYGq2/mIwuUJIgdvzLsfzpRJSzJcBaCJCkIe
         D2eoftVWiqP9XCkzNKpzwQk/43YS1qu5JpS91hh4YlrG97ydo4FrVjRBVp334h/9hAYu
         TPJQ==
X-Forwarded-Encrypted: i=1; AL+hErGJIDmPRe11L7cZiCfQNAlpOwIKr1mcbB/SokOpzIB3wsf0Sejb6P8u2kNr+0WZ8C3HvLDhRiE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGisJWay6ed3wRWR3R/qS2NzsnalYrmWJO6aVq3ZANkUod2A79Q
	j96BMJrOlY67WK+mjDRTZp9fjzIiSjFWDisI5MKKYxO5q7pYe+xZUHPn
X-Gm-Gg: AZFdTZdkJzFsGW47L976fCCBZ8qMeLcD2DfIsTmtNnbGi3N2YvDSYhFziKCHMTGoNMG
	6S8Cf3EuiWJqBlWyfIkuUNW81Emy5XjOJUpr3cIysK6uHrVfclNkbljqZCxRpewMrarcQfvX+ML
	ragTZG5Qxb7MCAMADtCS3AkoCQxeSuVVikNW9sROUPLaooQiudJt2xUod+iDFoAHPrWzNZIHCta
	tpdwZbCJigN7bR1bn8iRdYj0oC3Inj7sSRjzNm9CoWiQ+LgH9yiLgvX7M7VkfCVNhTRzg1i96yy
	Fysai7FzMDg9uvBVqZBxwDSwifaJkj7x/G9ICkAwxLu1Mr0+c8NMYvjuHaBMSe4we9Qad1+wNlB
	TdCzSrKXO/A1VOhf75uO1xS5Oz9BW9tMXPD9lNZQXtz5gCzYx+uQt8ros/iyoFOvP24i8qzONCI
	lGg9vxEf1ReIuPkX10/QkOgs0PF/P28ha3GtNK5lIuumuv0lDWrdv45FUO70+T+wflnZDVxab3K
	ISPQeNazWS6gk+uKZliWK+XeX12oohzOXzBzeYSQsWFzupt5BkocivkhjZyW87fgI+lS86QaHxm
	ah8Rsg4DZCg4An3zvUUgb/v+LFYJfzT/zzgPSmmYACgV99B09wqYWj5Atu499USRcDKcdNwQ+mu
	+yfXhzzWmR2d+q02wQ6bI3eeW9HIz0LfZ9l3lTNl7bxxrqAbFgmtSPn6K6jg1Ddfkge0eCKU6ig
	==
X-Received: by 2002:a05:6122:d2a:b0:5f0:50f2:769e with SMTP id 71dfb90a1353d-5f1d9f4d6cfmr2368320e0c.20.1797870913585;
        Mon, 21 Dec 2026 08:35:13 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9014eb3sm2245724e0c.6.2026.12.21.08.35.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:35:12 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 08:35:11 -0800
Message-Id: <DNQK1QG59ITZ.2VJ42Q8VNRIZ9@gmail.com>
Cc: "Christian Brauner" <brauner@kernel.org>, "Emil Tsalapatis"
 <emil@etsalapatis.com>, "Linux Kernel Mailing List"
 <linux-kernel@vger.kernel.org>, "Linux Next Mailing List"
 <linux-next@vger.kernel.org>, "Samuel Wu" <wusamuel@google.com>
Subject: Re: linux-next: manual merge of the bpf-next tree with the origin
 tree
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Mark Brown" <broonie@kernel.org>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Eduard Zingerman" <eddyz87@gmail.com>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>,
 "bpf" <bpf@vger.kernel.org>, "Networking" <netdev@vger.kernel.org>
In-Reply-To: <ayk2M37Gf6Z4Bo1O@sirena.org.uk>
References: <ayk2M37Gf6Z4Bo1O@sirena.org.uk>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 21, 2026 at 02:22 PM Mark Brown <broonie@kernel.org> wrote:
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.

Thanks. The resolution is correct.
I already mentioned this conflict in the PR to Linus.
