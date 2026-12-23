Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044539;
	b=mjwAD6LsABMBuwlEYCZ+ATivYl1PZ3975UTt0ZJMnMqhi6/z3n6BNjovfZ+y6HgzfCG3
	 EcNibiecxuCvyrKUfYxTRlQneL5WbsIAq7AikBBvmbz2jbz+WXkAX8+4NEmR3l1VJY+NW
	 rkIUi6VxqUJC/uEL20tYAqxQFjKkROSrV8UQsXtglUUqfWjKfDvJtNqNDL/tvNBa61DWW
	 34kmfWVz4pTMghqGEvIyhAcU9ZPROLUlc09Uywyo7XQNC9+G1EUFszq7YbKqy5w/xfZSr
	 D/G/qYVdTt3pS4R2rFjTlxZ5/Xfrajj1p1AGu9blkUxVLjVF2wiwpahVxpDJxgKsbUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044539;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CTYTuhbthoOaSVenvXX0aRT/u15hAhsR1v4tRN0+IGc=;
	b=OVam/L6zJMrwuKw0dS290opLzjmNnBcjYoRQlnxLQQ9lC0+N8uPyl7X3YG88M5HNWZLY
	 N60jz3W77qUra4Plw2CZs0Y720guh9hdNKqJYGbbBIgAonfM06eagIG+jAr8DTRCvHfMl
	 LqN4qXajBW6D5NvABTOvMUe3gnrA+Oq4/CLqyTwl0hf+d0HZiNe9yJUOQ82Dm6+TRs66k
	 KXqxY8QZ/ZRBjAL/UkCmN3QifehVt5foegmpiV1aswl6R2uP7HC50mMo6Sl5J2GYEXtH8
	 l7MESPTA7gmec7OzRaZXYLV7xnRnBrPu6uTZY/h2gVMysCbuEz2feqP3KrfCZbxDCVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="Ya52H/8+";
	arc=none smtp.remote-ip=162.62.58.211
Received: from out162-62-58-211.mail.qq.com (out162-62-58-211.mail.qq.com [162.62.58.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F334606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 16:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F334606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Ya52H/8+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798044533; bh=CTYTuhbthoOaSVenvXX0aRT/u15hAhsR1v4tRN0+IGc=;
	h=From:To:Cc:Subject;
	b=Ya52H/8+kGhZ5DF/knnmqm3Ra78XNtdVXXJ4H6RL3anr+Qiz7LVPeD3u4dTMhMiK0
	 4XKvlHQCDvJktYlAQ6yzvdVdSwCea9xoggYUOEst7XoVoK/Y6pC4u1U5KzazejorLd
	 fAfhjyCYIXo2z3/Cv6pLmdKSQ/ig7MHxeQnyLOvc=
Received: from [127.0.0.1] ([111.55.9.132])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id C333D2AB; Thu, 24 Dec 2026 00:48:51 +0800
X-QQ-mid: xmsmtpt1798044531t0lj6ie70
Message-ID: <tencent_E65E1766F612C4264F03489E5FCFE9466508@qq.com>
X-QQ-XMAILINFO: M9IkCq5LT1vIplbhY8HVfdIDRwhy+kHicBqXASErFPSp1eNsdLkIAmbe2xHCSx
	 RYcKTIAoy13IKuVXyZ4tgYorbCgpb9RwG9ADnC+000+KUPflf3Xm+bDGyqRjzdxd5EAx55VgQAlc
	 /alqYXWRIlrtuGhVm/0McQkB8G8XBcMvRes73y0ympsP0x68c8nIkGvRe4M2GDJwGA35beQnxPYx
	 G/1MQpAVxahGDzNxtGOziCKNt0aRlvjNekzri6rUrdmX7Yldz1XE8aW13FMbinmRrNdYXjSBtkEi
	 Xt8aqs5H/3hrEJ0tlM3owKRdpB9+k3iAtjriIZxELovjqE1p0soKwfXzchDRs3YVkeW2ewYUW6oS
	 vjSkBdCCuDZl89tnK3uxabp/H+n0Y66zmDzBEB1R97D1nzxmvHTJZmbJXvNXyx1PcB4CXk+U+9Rk
	 y/XmxaEKKgF+qAiizUdWsAC95dRb5qSs/6dmvQfXPV0zbRjMEw//ePBQbkcOcZqyvaTB5twPuxzU
	 /6tTVnp6yC21a0BPW78BYFuZqvc7BOatWwRbVzDkub3g8lMQKixzOpo5cet9qjcY6fo/PmT26kzC
	 6gNrg77uWhpuNTWuDudT/roqoFCQE226ljWxhIdbMzIuREHoV0NN+YflPks6COn6pUGOC5VNkStp
	 +RCo5f9BvZEiO79ayfAX8JmR68p2OTOQu5tl8QH6lgM73zy8/63r4sZZQgaFXS9PvxtgDy4g1E6l
	 rQqXRSMlEMZOSBWGofjjmpwAIpkV0Lqn6ZEn8zlcPfgt3xUCLaAoX/dFvRSoBRd1YeSgXGriK44s
	 RlC8WDLEEbUIjypM+tfsgJwARMr+XLQE6vWDk+B1teqsuE/bQLvadRioT1dD0o7afEvtfnSUxdLf
	 YWrRdk/W8fU0BkNijec9+2LizzzwF+EMZgE1MHx7OKHdG9nSMl6Jm3U86AhgOpexCY3au0ft0moU
	 nrvD3nuOdX/p0uLVFVaAJ9Fjm78fQR+0mBwL86FLqGouiICyFfiUQZZeJ7yXq+7GOcodXmdj9um6
	 K6r+fIKqOQ8b99zs7GSpynGilRjAtwkNeCTQWMRsISA6xJRSirDvxXqsX6lVvcrSPiqMvbvk/cbm
	 6aFfWNBzpWWY/4OwEtNHf6Vj6u/3vPVzR0F4giml+nL+MlWAg=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Hang Nan <2122295973@qq.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev, netdev@vger.kernel.org
Subject: Re: [PATCH net v5 0/3] mptcp token hash ordering and token 0 lookups
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Matt,

Yes, v6 is still needed and I have just sent it.  It is 4 patches now (v5
was 3): besides the "mptcp: " prefix and the dropped KUnit case, I added a
patch for the passive-open clone window, where the socket is not on any
token chain when the reference is taken.

Sorry for the delay.  I waited for Sashiko as discussed and then sat on it
longer than I should have.

Thanks,
Hang

