Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618384;
	b=XohIUrJML1o2jugakWlSZcvPloPWYGlHAkOljM70E+X20/8xdWArg3E6l7Hg2gH56RkC
	 lA1kUsYtKKufh2OxTb2LXe03JUX5OMEO7H+5BSVqW4d4ybyqilFN1mZn8C9wrF2R1xKqn
	 fj1adVK/ccvbWq8wHocnyKxAjo197/yKCncYqz3Pzp/weZ17UlU9N0cjH+cNThk1Km9Ou
	 rmKbhjjRUoyYnuV+FYSCNquUgjtRdCG9omf1wACC/b15zqQyupxGGhbYotpp+PO2PGzXe
	 q3J5YRQbzUF0XLcRUJcue1egVouE67eCC5wlcPYPMNzm9JjQfdOncgZSp5lXu4vghIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618384;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=KbVegUmbQnUPP2dAxpBhOQcfpjT0wx3s4FaakI0Iags=;
	b=tC9qDcNbCLXtn51Fo85MFppnkZWyuvvHguWwSF9K4/Evt+djfzYaHT3pW0qfPhwo8UaC
	 knPm+fADDj1F9CmUkpZx25JdBu+FvFegK0BbNqXgPwiQUdHDD2ePeN9sgk5YE2xLdipN9
	 2iO7UEOxu1BZytlJoE4555jRCIxNnONAszUOxJ8m3a5dHNwFsqPEzKhfn7Qz1QGlLdHHl
	 cKhxpFcAnCbhjUGrDfJYtbJ5P7KttiaGsKCsZy/IyprU0kXc88PJngdwjP8Vag33NafMR
	 PPCgirwUnl8XOZ5tHkF03fUmYLKcKHofnvkT70twtXGNz5Mv8xPdF8fvPB8f6i1Y5Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=WI9OEYrT;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4D32B606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 04:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D32B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=WI9OEYrT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=WI9OEYrTBtPH78wmfvNu8x2r9vUlgUadeq+9Q0KYurDa7FzvZIJ7OCLxZw/GuRfcSrMhxJLcEJEGH
	 q+ANIgEFIXMnnyHhnHlrihndVugayOVULJFOpxIb9FrfsOd1RiUFqsnVIwadK37+2M2E6+7GhF80hB
	 szvns3K1L1qa1UKg=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app06-12006 (RichMail) with SMTP id 2ee66b163886c7a-83a70;
	Mon, 07 Dec 2026 12:39:40 +0800 (CST)
X-RM-TRANSID:2ee66b163886c7a-83a70
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from debian.localdomain (unknown[39.144.156.219])
	by rmsmtp-syy-appsvr02-12002 (RichMail) with SMTP id 2ee26b163889d63-74d2c;
	Mon, 07 Dec 2026 12:39:39 +0800 (CST)
X-RM-TRANSID:2ee26b163889d63-74d2c
From: caoping@cmss.chinamobile.com
To: netdev@vger.kernel.org
Cc: kuba@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	idosch@nvidia.com,
	rahul.priolkar@asu.edu,
	caoping@cmss.chinamobile.com
Subject: Re: [PATCH net] netdevsim: serialize psample enable and disable
Date: Sun,  6 Dec 2026 20:39:37 -0800
Message-ID: <20261207043937.1345308-1-caoping@cmss.chinamobile.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207022250.1198354-1-caoping@cmss.chinamobile.com>
References: <20261207022250.1198354-1-caoping@cmss.chinamobile.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please drop this one. It is superseded by Ido's fix for the same race,
which was posted before mine:

  [PATCH net] netdevsim: Fix race when toggling psample
  <20261206163029.238173-1-idosch@nvidia.com>

My measurements of the leak are posted in reply there in case they are
useful for that patch. Sorry for the noise.

Thanks,
Caoping


