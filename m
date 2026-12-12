Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797088297;
	b=Qi1aoTuQLTgiip/opUX9ot7SDhGDPf46T0/U0sAqeoermHcstqhnK/4j4aSJuxBFYYJw
	 ejtrTbNQUAeWRbug4h5735y4vWZiAiMhAtn4brxoHteavPhzo/Rwkmkfu5kPlsVxOjzYT
	 CFJBh/oAar97xWdOKUA6LBgRFI+7oaezr1sq5ZbIO7O7nxkn/pFl5eb3jiZWxaVs0Ia8G
	 bX8iKAfMCJVDKmwoYrWdytU98H9Xjk5aWAY8mRKFpJp9DbREpmi6AfEka57uOFqI/XUnA
	 wOGOcZVWjcW0K2Nl7UQT5UZVYEQzW1rV+8LF/Dhmp2fwIWt3fnD84KhaTV43HC07Geg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088297;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=hz0QAwVTbigD/5rhVN7b5g7LvvPw54Z4DzsWCNBAi3s=;
	b=F0J898qm09EjN7GmyXmYgJYdVKAqykfGbO47qyiF8UI/JNc1VQirhaWIRCiZcbZgAIsp
	 nLu4t5Kg8DBOUTe4jufZbXXub3rGUdUN3JWHuTfJhm84XEOipMT4LUB+9q5BnZOX1hvP3
	 cnE7W80f2TW3DAUniPUq5iIJrCLlO9urfgjUTY0MxjWpZkMaqVVyFsaEhU+dyVXqhmte2
	 ZE2+pkMUR5Ss9Dfiep8hxDeysmoae9FJIAAJ65wIs2QH9xyt0vNN/qaq4VmRphNxld6AM
	 mr45LCuvY1Eovgw6FFu9cpyX+vDCuETxzYCeG4ihRMmtcq+zTPjLoXfjdgiKm3q8/Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ab6xrWs6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C57DC606A336
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 15:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ab6xrWs6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A74371F00936;
	Sat, 12 Dec 2026 15:11:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797088297;
	bh=hz0QAwVTbigD/5rhVN7b5g7LvvPw54Z4DzsWCNBAi3s=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ab6xrWs6j+NpjXyEhA5PgouoSF5qq4dHIPGj2IOumqmltl1oJ1W8E/JsBhGw+nLPc
	 6uxAsHhPa+ypycq3mdgvAhdtHqVNjFkt9+wKcVtWLDsfJWes4oMi4Lz3/XSCwVU53T
	 n4VKi55N+/eYqPdZLpWPp0iU/XBkR19JE9We3SjjMWj+6VOQLqKO57QJRLSIoG91W0
	 7iE4kK1btussr4QtyiNovZa/HFytHxl4TqJm+AA0aDx7NCMNBnGNFPf5UExuPHKBJG
	 kdCJxfKRB9m9mydxnjk+b5O4CPWfu5VaxBa2DVC3JwGUkWkFlFZOLI0XMBHfCLs3TD
	 gkHXIYIDzpbrQ==
Subject: Re: [PATCH net-next v2 05/11] selftests: xsk: let a received packet
 start inside the sent payload
From: netdev-bot+sashiko@kernel.org
To: magnus.karlsson@intel.com
Cc: netdev@vger.kernel.org, magnus.karlsson@gmail.com,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 bjorn@kernel.org, kerneljasonxing@gmail.com, intel-wired-lan@lists.osuosl.org,
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com
Date: Sat, 12 Dec 2026 15:11:36 +0000
Message-ID: <179708829624.3148.5056770334165379427@kernel.org>
In-Reply-To: <20261208120959.1194255-6-magnus.karlsson@intel.com>
References: <20261208120959.1194255-6-magnus.karlsson@intel.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] Two comments added by this patch describe the new `payload_off`
  field wrongly.

--

selftests: xsk: let a received packet start inside the sent payload

This commit adds payload_off to struct pkt so the RX checks can validate
packets whose UDP payload starts partway into the sent payload, as USO
segments do. is_frag_valid() now works out the expected first and last
payload words from that offset and reads them with memcpy(), since they
may be unaligned. pkt_dump() now takes a pointer to the payload words it
prints.

> diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.c b/tools/testing/selftests/net/lib/xsk/test_xsk.c
> index 2aadb95c61faf..f13e1c88d346d 100644
> --- a/tools/testing/selftests/net/lib/xsk/test_xsk.c
> +++ b/tools/testing/selftests/net/lib/xsk/test_xsk.c

[ ... ]

> @@ -965,12 +979,18 @@ static bool is_adjust_tail_supported(struct xsk_xdp_progs *skel_rx)
>  	return skel_rx->bss->adjust_value != -EOPNOTSUPP;
>  }
>  
> -static bool is_frag_valid(struct xsk_umem_info *umem, u64 addr, u32 len, u32 expected_pkt_nb,
> -			  u32 bytes_processed)
> +/* Check the first and last payload word of a frag of pkt. The UDP payload of
> + * a received packet starts at UDP payload offset pkt->payload_off of the sent
> + * packet, which is not 0 for a segment of a USO request.
> + */

[Severity: Low]
This isn't a bug, but is "not 0 for a segment of a USO request" accurate
here?

The first segment of a USO request starts at the beginning of the sent UDP
payload, so its payload_off is 0. Only the segments after it have a
non-zero offset. The commit message gets this right:

  "A segment after the first starts at a multiple of the segment size
  into that payload"

first_word_offset() also covers this case, since it returns PKT_HDR_PAD for
any off <= PKT_HDR_PAD. Later in the series, pkt_stream_uso() in
"selftests: xsk: add USO cases" fills the field like this:

    rx_pkt->payload_off = j * seg_size;

That gives 0 when j == 0.

The new payload_off comment in struct pkt in test_xsk.h has the same
wording:

    /* Offset into the UDP payload of the sent packet at which the UDP
     * payload of a received packet starts, 0 but for USO segments.
     */

Neither comment is changed later in the series. Could both comments say
that only USO segments after the first have a non-zero payload_off?

> +static bool is_frag_valid(struct xsk_umem_info *umem, u64 addr, u32 len,
> +			  const struct pkt *pkt, u32 bytes_processed)

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208120959.1194255-1-magnus.karlsson%40intel.com
