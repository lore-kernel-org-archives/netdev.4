Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953952;
	b=wPS9Ur1QnGELH7G6WX6b/d6/vNoTKgtG/KnrBPFHFS5jszumSIMuwtibdyqbz3Y9ntNz
	 Lt/NElFjaKAML37ftpdqbjluWaTeVWtsovsmmcwfzRZC+XC25qQrKHnzHWFHJeelAx+D6
	 GHeXeK3VZGwNeDzgEZ5cZacPX4HhMm9Hfj/4DRuI+B4oEh67J0Psq4ejJqF5B7sJmYvcL
	 6Mk9EKlD1eEkRIVNAA+YqRE15THRNppxUBCUJwxpKvUDXFniLxbJluUnp0BsnF0hsl/tw
	 0XAGk9/e6mAtTHHj+4LlOBeD4QZja1hSrSDCX2C9/GJ9IkYZsvNJ/b58wE6+kUun1Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953952;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XlDrSeYm40EnGnzhlHAIWgVB5tJsKXGX6kOt0NJXzqk=;
	b=5AnF8RmkR8cCVV6h+3H59KbAZ5KKI7RwrzxQIDvEZtMgnmSWlYeoBvPP5OpegXEuNC1m
	 4kIpiQxU4jnIdLCwWtYKO3OiQ0AtUHmkdPB5vZJllpyQuXSiomnQhtMdp4EzQj7JrpMRh
	 FoT5yhcFXKkssTsojLoxn7HrLk5LrkE1Kr9bV3z2oHne9IO9wH3MAyIPZREFwoZ3wFL6s
	 E4ypHMwM8NdOH3jK68b+lV3qe9/lT9uqtgqw9jjEf9XDGVwC45jPcuLF0ZQxorulMRkCH
	 8N/ijnVvPmaXuUoYtentHWvGiGC5DM1oWpQ32RZrFGd8bgmT5z9vd4oJql6kt5gXOCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nvU1tzNB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA85606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 15:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nvU1tzNB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81B6A1F000D9;
	Tue, 22 Dec 2026 15:39:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797953952;
	bh=XlDrSeYm40EnGnzhlHAIWgVB5tJsKXGX6kOt0NJXzqk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nvU1tzNBbCQ/GH3feN8HcOXc7GeNHBKrtW3TbrtR6quJSDo9m4HbrgY4zzvAnuIKK
	 6LgomBkkI/SnzalUEDSmfDkHHY/scFjivWLpGfsj67TnDuEdHnhD4HUL/vZvyPmXEy
	 V8aVZRBa/Hdrvw6WvCoAFkf+aFXCAQBHLHbICWdGc5SJhzDhSBOMIJVU6NmslJdoDF
	 /AxAzoJThaL3NnBRLXxbsMlqRQQIrBK9Yok+w8DD4WCZ5yYwTd5X7mhNlPocOb2S22
	 f5M7c2QsjIzeqNwlJXJ3L0wkH+4UFdq+jI9yoJor3GHwtwXYukaYiuGHviTICBAmL7
	 FVrPF2QD25vcA==
Date: Tue, 22 Dec 2026 07:39:11 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Cc: <netdev@vger.kernel.org>
Subject: Re: [ANN] netdev development stats for 7.5
Message-ID: <20261222073911.00383305@kernel.org>
In-Reply-To: <ayqSOv+Dyla+rUuj@boxer>
References: <20261221152440.30aeeab5@kernel.org>
	<ayqSOv+Dyla+rUuj@boxer>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 22 Dec 2026 16:07:38 +0100 Maciej Fijalkowski wrote:
> I think Willem might be missing from the list of committers passed to
> git-stat.py.
> 
> I noticed that I have 5 selftest commits in the stats, while the networking PR
> contains 20. The remaining 15 were applied by Willem.
> 
> I was able to reproduce your numbers exactly without Willem. Adding
> willemb@google.com brings the direct commit count from 1594 to 2347 and the
> selftest commit count from 106 to 190.
> 
> Could you double-check?

Ahh, I did add him but a backslash sneaked into the command line
so I think the script may have tried to match with a space in front
" willem.."

With that fixed we are back to 20% commit growth release-to-release:

-Diff: -17.1% (-33.8%) commits/day
+Diff: +22.1% ( -2.5%) commits/day

And you take the cake for selftests :)

Contributions to selftests:
   1 [ 20] Maciej Fijalkowski
   2 [ 12] Mohsin Bashir
   3 [  9] Stanislav Fomichev
   4 [  8] Petr Oros
   5 [  8] Jingjing Xu
   6 [  7] Eric Dumazet
   7 [  7] Ido Schimmel
   8 [  6] Omokefe Emmanuel Onanaroghene
   9 [  5] Matthieu Baerts
  10 [  5] Hangbin Liu
  11 [  5] Yongjian Wang
  12 [  5] Kuniyuki Iwashima

The rest of the stats are not affected by committers. 

Thanks for catching!
