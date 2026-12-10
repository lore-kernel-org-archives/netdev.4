Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894880;
	b=5ToWYorLiVAwXjjkEBSIapPyWD1hOKfQYnoqKX5mBHztePMJcfRD8c4MDL5ZS10UOhzR
	 ZJsEobd8G2me3Q9dR+PXbZD9kSNyRoJ6P4dMdAqQrwBhSSfQyWN/TBZxFZ/EheCyfg6ff
	 c8oG1AzeBZvSsBJpBKMcO+E0JIm8JDz/VYyD1KNzj8uKJYmjEtcbJPxy4RONL3X7IhJJv
	 uZwstl90sUpnRfPOIv+CbyoYOeNcO2xDJBTsi0LiPAJsprpX0zNaul1dfogampKiR3pyD
	 nTUgIWmZq8Kn909c20VI7ukIm6MAw6wQLwf+CYrWY1z89bPQ7Giy1dWKIuwTmBc+D2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894880;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=CVA231nk6MlScBSX9rGcn2LJ04acMAQJPqHcQN0UF78=;
	b=pSd8/yg0UMpTlbjO0/iM0BCUotqKGNA1H3hc/KUAuyJAHvFgKwPoR8nvGp3xTQrETk3u
	 THXYqBlEvgiII9Ti6LHnr2VU1OzBai78aIPS8A3oDvSKYW+Nm3SQy/hKZ2SZGj2GWK3CO
	 n7ArxiO1Fls38SJrKKtDh+JzCmPim3zsKi1cFlil94dn6beRejDvdU2qaIu/AgUf845PU
	 2r/lYxK+x+1OiUJ+lYmbYVP0u9KicS85rbwYBLskJtGBj4wfXnRpWWJ6hnPLjGbYP5kJ4
	 hHZyzMw53I9G0DoWmqiVhCr0J3BsnBJdrQRm72lGS5P8QqDhaZe43Kn4fedE3rupX9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=aenfXVKY;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=Z03QlxIy;
	arc=none smtp.remote-ip=23.251.234.100
Received: from e234-100.smtp-out.ap-northeast-1.amazonses.com (e234-100.smtp-out.ap-northeast-1.amazonses.com [23.251.234.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8439B606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8439B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=aenfXVKY;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=Z03QlxIy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796894878;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=CVA231nk6MlScBSX9rGcn2LJ04acMAQJPqHcQN0UF78=;
	b=aenfXVKYeY4+13q54VTT4QJKCP0pqvLyVKfkqe6/AS7QY5IwRDyTbBFLDkSJhjul
	2Kdu2Bhl6Blv5pJOtFpwI2sQehSY5866/o4mSYzEL5ssC72wbzX8aywBdVxZZcev6ED
	qXK35SvbMlM9t8yQ52hC4K7nL3UV8epUC6U6i6xb3adFBdIFtOxDnuGocL6YTUGFWYq
	QLdJ8PYjjTXLGplPlnsf4VHxK7VSlAK2jlyOED35gnaBt8DFVzU3bMsDGXxh1ypM6Bx
	wSEyMShRcQarxVVkeIytKa1dVRnbGQ0OcMZjhWNOCbmGFDCVnVPQhpWd/CYrlPWvvNA
	JbhGdqBHdA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796894878;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=CVA231nk6MlScBSX9rGcn2LJ04acMAQJPqHcQN0UF78=;
	b=Z03QlxIyERZXpegSiAoY8vQxxxfr3iizv/mIZQzZdPvPGZAqFuCa2690H9LpBay2
	Fre5QF0YtH1sNy8BW7fqy9qKG7CnDRSEt34/yl5zU7ZJnwdhr9OFVba74AJAm1/dCd6
	rci/80PJYvpRdTL47itGwG0fVCxOjils2MTZ4UMQ=
From: Customer Care <care@chinamailservice.com>
To: netdev@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8D=E2=80=8C?=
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
Content-Transfer-Encoding: quoted-printable
Message-ID: <010601a25f47ea2d-96af047b-c579-4538-9100-a280d037941b-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 09:27:58 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.100

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8D=E2=80=8B
