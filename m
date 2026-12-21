Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865228;
	b=jnlmpObN4ws1W1DLrPOnKzBt7LtqptNaoIICw9DiciMnoY7jyxVbSbM98prbCv9Ta8dL
	 MCF6mVjyvdcBy0z/etJG2uEWQ5ftrxvZ8jDSZ5l7xJIxDr69VtonCiwbelE28hR8mvop/
	 1WwoitTyBKcsL6iyItReGb7qZ8kkti9xULd4b8y0Hz9XevDfthnl7F8zqBODLPOK4Za5T
	 9hD/ZYrpm4AergxZwOo1kel7pIW9vBdZ7voB3ofNwwEJIkKWESO6KZNKgR6b9rJX5qoIk
	 v4ziawn7T6X9zAJLGC/ya/qg5oNR2+aNXLAWI3Oqx99E5cF3GlDBga9W0oT7XjT2vRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3i6mc/+ilSu1zR67N97gTDxmx05H2DU3YwM4kuaPJCY=;
	b=tuQQILy4aN7g9mP4KTISxIyFjE/6G6G0OLsLKr8IISsCLDFJj10qhMZN5jC9ZVFFKMgd
	 nt1uybi9ZNsmrT3F+UEV2J32BMfAgpoORGLQQpqTH7v4ggZKWXn/jbJW4bj80FBPOpFtz
	 N1jee0mpqpH2qgfZXZEawpy54/3/sDvEYCkg28IossiIr4qdDWnhp/L6SrP/g2WUjHJb0
	 cZef+vMSBwCf/U/bTe5BlR1sfjTO+XaPxOHLhtP1ROJf0IE1WhKTJodYR2h+78+nTj9dA
	 45YwutDFRWWR+py7KXfMy/FEZWvZkvH3gC04RPKRNdee9OIAOgXOOxb4FG13y1iRF8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ofmyqPtK;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC26606A333
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 15:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BC26606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ofmyqPtK
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bb812cb6deso536643a91.2
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 07:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865227; x=1798470027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3i6mc/+ilSu1zR67N97gTDxmx05H2DU3YwM4kuaPJCY=;
        b=ofmyqPtKtJLrl6zUL+qTzwqgmOb9GkvCdfwZn2niI7vhndCBJhHBBuKipo6xMs6hwT
         0bFWfMjSBSPZkc+iHzTqawT5WvFXPaWmrWsDqdRVPBA/Pp8CbXyqDlnWA25Dc3KO8yv+
         Bu51geIPzTn5tviTJUV5nkTeHmCo/BaxT+65JWa78eCncnK4Gb9c9qBpBql1MxmDJT0N
         ppzgG5tSHGlH8421oHQ66mQVxduonSKxsd7Ax4fmUVU5Z62MkdS0pKBx12sgVyUx94Zb
         YMTe9PuZC81NC0UhcU67hxVmejPUIVB3Woqcz8kan2PpO1G8QE/kvp+IaaD4wgL5OEfU
         osCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865227; x=1798470027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3i6mc/+ilSu1zR67N97gTDxmx05H2DU3YwM4kuaPJCY=;
        b=Hki+r9LR/vQM+jaXxL4b5g9SV26+KcqDxnbfHa9ZlGkXpxSTBrA+fW+RLe35HHgddS
         0pwcL6drB0tXc6Eufvpqq7uuwPiZLOnJ0NGnkarW1AciWcdzKpYwMAUEryT/3G64INpi
         p7Q0tMXD8QGi4FQCdIBkJklypcH2JYhhL+rEjhwNtT9+GTG7fWaL+F4Jgf+/MO+pBiZp
         /w/aubJz5z5Qxbr38TmrHwwi0WGNdSQRMHP9YcFVPzshCo62WY68lsubxjw7qX0j5MtQ
         j2WjbR5AZnAGSXgytby34UY3sjUlfyrcMAAKxMpSzrO4NAkf+PnIMhvylTKRp+VyONl2
         WxGQ==
X-Forwarded-Encrypted: i=1; AL+hErF/MmCB0cIkp/jaCPdBkTFlR+6OAYgLffQnITSnMXa/GEE7vq5EuyIHkOl7mAt8Hoxl/Z1BMtU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHJBKOSGIvJrajhloFmC+ekm+2lawznWDKgG9Xu0aDjX5M4abQ
	mUOlpYWjcgOCbec3PmxomWWNgjsR2JZ81F3Gd+aKgMNLkJ+bIPKH+CVC
X-Gm-Gg: AZFdTZfXYSgMi7E+ArjNeh5jGX57s0SUIfIHlOZyVV6HYO/DlZoWW/nF1zbDOjnu4+Z
	3QAp12Jw6FlAmnMzpIe4e0Iw69DqjH1bLEQIyVoD/s1htP0Po/bTAhj4D7+RRM+QQkgOh2XEG5h
	tltFrRwa7nIzIwoicjpiRfTVVyYkqofXKr2cw0aO2FMd86S37g4m77bxiLuFH6DAvBOzcTQU3GX
	HsQsYe9FK0XvjhGIpQ7+L2BJ9tgXIagYLBa/CFUwOGGr8u9k2bSNkt7/UbdpTcR90pFYthhxoW+
	pdy2KO9lIhtrTnoRB5q7k2IllPw6nkZpcOVVuWDDZ/kkx67uLOp/aQe8Lu/MJkVhqtiSvdS8Zuq
	oLkUWtrCb0QvecCgjc5xppIPj0R2nkwOdBgUlA3Vsm4fqgnjQ4d3v30LORas3Tl0wN8SiHwlQTV
	Zgto1eIj9Gq0l8z0RGQCzhAAWLpUGZVsbsKLfNEzICVyT/f52FgKZbNsCQhC2rE7hO7fC5+UYkH
	RJhv9M2AYoloL975+cHpeX+y+Rc/dsIaKgpMawMYaOxHPfwTJ8s0H8V2pIq8Sp5TIie/WGVL80O
	WlyPxHVfOKkn/BQu7gc0VB5ZEAChY3zemEr3K1sQ2pWuoSRvF5nBk5w5V1EIQ1wSDojXoL4/mIq
	zX9H0r9jYH+uhpZo/tc6uVVDhOD7DYewb+e/OkC+mzzI5IJabKit8BgQ=
X-Received: by 2002:a17:90b:1648:b0:3bb:72b1:2444 with SMTP id 98e67ed59e1d1-3bb72b124famr3673038a91.62.1797865227262;
        Mon, 21 Dec 2026 07:00:27 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm7912004a91.8.2026.12.21.07.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:00:26 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: ms@dev.tdt.de
Cc: linux-x25@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH 2/2] x25: re-validate neighbour and state after release_sock in sendmsg
Date: Tue, 22 Dec 2026 00:00:13 +0900
Message-ID: <20261221150013.546-1-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221143411.1737-3-sid753855@gmail.com>
References: <20261221143411.1737-3-sid753855@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This patch has been dropped in v2.  The same fix already exists in
net-next (the neighbour NULL check after lock_sock was added in an
earlier commit).  v2 only contains patch 1/2 (lapb UAF fix), rebased
onto net-next main (73726e7bf8e).

Thanks,
Hyeonwoo
