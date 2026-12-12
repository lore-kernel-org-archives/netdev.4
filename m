Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100673;
	b=bYJe0kobWuoz3Qsr2mYyBUUvRDEQYS6lXYR8WqqJmLSsaw3Q2qngyiDLssy9lt6v1vYa
	 pV7vn088IFIj/JCdd92JeeABQ10N7tZmZdh5AZOlGUWuEyVLWJu7kyBRmpTsxYNZuRqPS
	 cpGpwmJtRU6mcu26wyID7MyAbPxdA0oKFwW8Tn1vSOMseDhU39nqnJbr/uJLtxpq2mHiI
	 U5aPGyX4kSqls/23zztxvwC1D5fi+m4Uu7PiOrnnzG0rBq67Dju7ca2B5dmy7Xex2F6PK
	 K3DpU6zAx5QNnvvsJW9fB8+HnzgZdmr+D1pCgLghdz+s5OQHe0BbXadn/zmkj6qmizA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100673;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=oOKtZG2qkR/N/aKQKarqwEYvuoOaB6Q1UkoWbShI2r8=;
	b=RZk5ZmrS9JjnhtG/joVWNHZ3dAMzUVBI1tEeTMhr/6OHtEM+iojuc525RYu2Ml6YJp/l
	 cG9ck+Z+QH+PAUKHRtPeJIJ320p4pjqq+UD7+LnLjXZLMAZdBf1GujIXZOt/Jt3ttVIJ/
	 rJnXmYeL5W6qfIg8BpQWgIiPIKKh5WF2ImgSt5jIc2OM4pyTlJ0oBeDGZ8F7VSChz9R8G
	 H52kP9y/Q2HVKaT9lkUJsGtn7SJARjoohtod0em8rApxcVEWcZ5hwug7j0NKHGrdqtX1H
	 +UJcF3JyAbVEAj9ZjLquxGuJ2R1y3H1vHx79lmb+Q3aKjxLBB/su4i4ECnlwn6B/Ivg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=evmO2xok;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09324606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 18:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=evmO2xok
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EC341F00936;
	Sat, 12 Dec 2026 18:37:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797100672;
	bh=oOKtZG2qkR/N/aKQKarqwEYvuoOaB6Q1UkoWbShI2r8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=evmO2xokq0xUMnxkTaMUSiMhrDuPTjVrJRnvT03fcRF1Stt+exA9BnT4MuxbRrken
	 s0MfZTM77v+VzSu5Mji0heHGP57ut4thMaFXof//81pnu3GJmURYrswbYoj5z2OL4X
	 IK/JYjwUQpihztQvHeCxHA9S/MGxMK1eh1QbnhBpAt0cnL8diGcum7wacWgwQXugRX
	 qKvKU50hxZ4/JSlM7VlzzfdASGV154bLRTnY6EjX4n1HtPeO1fSu9t1CjYJnOlAZSj
	 ap670Lnslfm53I1u+1JVnBFh1bRROWvFc03gWaueazOjud6L1aORcYuYH9dyvnSb2W
	 P0zaWRg/zioEw==
Message-ID: <72f76f21-34db-4cb6-a971-73c7ba4c6e1c@kernel.org>
Date: Sat, 12 Dec 2026 11:37:52 -0700
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iproute2 v2] ip-route.8: document showdump command
Content-Language: en-US
To: Aman Sharma <amanrsdev@gmail.com>, netdev@vger.kernel.org
Cc: stephen@networkplumber.org, amasharm@redhat.com
References: <20261210061238.986293-1-amanrsdev@gmail.com>
From: David Ahern <dsahern@kernel.org>
In-Reply-To: <20261210061238.986293-1-amanrsdev@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 12:12 AM, Aman Sharma wrote:
> The 'ip route showdump' command is listed in the help output but is not
> documented in the man page. Document it alongside 'ip route save' and
> 'ip route restore' in the SYNOPSIS, DESCRIPTION and EXAMPLES sections.
> 
> Also note that device indexes in the stream are resolved against the
> current system, which is why an interface that no longer exists is
> displayed as ifNUMBER rather than by name.
> 
> Signed-off-by: Aman Sharma <amanrsdev@gmail.com>
> ---
> v2:
>   - Resend: v1 was sent with a bare "[PATCH]" subject prefix and so was
>     not tagged for the iproute2 tree. No review comments were received.
>   - Reworded the description to match the wording of the adjacent
>     "ip route save" and "ip route restore" entries.
>   - Documented that device indexes are resolved against the current
>     system, so a stale index is shown as ifNUMBER.
>   - Moved the usage example into the EXAMPLES section, where this page
>     keeps its examples.
> 
>  man/man8/ip-route.8.in | 27 +++++++++++++++++++++++++++
>  1 file changed, 27 insertions(+)
> 

applied to iproute2-next
