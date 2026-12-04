Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408731;
	b=ZECJ0K5PrxaBGOyQhN/8zxLZAWLb2wojqzsqopLke8/QsZZ8/9gJeGsWL7hpNZA0tzmT
	 r5YutfUqjiYiA3GTGBQHnHRClHk0ZrK5cgcaRqMLnmhIzcn3fW93zr4liXj3O5GIGA9Jr
	 UuwOP14bL9TJ9s32hm17LvZzKSf6wR5C8gzkdhcxdXcIzv+3IU2o03MhKG8u+ozw9qQv2
	 2bt+fJWPDMH1Wk/FofdRUfnb76bpjwvuSr8IXLOl2cxGHr7t2RWyTP5apxMhcEJio2FTL
	 QG5O0nq6EbBI+/ougitDu1PB0uz1BnsvY9OjYl4avO032c+uyXG9A5z3KqnYW7hiM2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408731;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=MogmNtFMpsqjDWAdybe7T31H1D2yBvnk3tGilku0CMM=;
	b=0RyVeLNeS8TNm3ELb43x/15mEKWz6xT5fdMBSqkUSdboGPTldVjODoze/syQhQT7nIVp
	 7Ev3r7yGG95iZZX0AvTZcpsqggUt7KbrMIdCAQuaTcdQ31FMfyQFX9H74Wytgqpjb5OTk
	 vZueVZs43yd3Ea2VFEbQtSUYHCSKV6o0El+lRim+keS2n1PVG1szeUpFZqw+2HNvRY9kO
	 C+Rc0M6IE1VvZnu+F1U+JW9k5P1o9mnOynNtgS/ScirvQSQkylBUano58esA4UBn7s2kC
	 6hdm3XzpoirRv3AMO03UzyNtJ5ynMX7NxqdmB0HpJ34wTYAWz6RxLkIon6mECZ4/pxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NhRqlCBW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23CE606A336
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 18:25:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NhRqlCBW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1343E1F00A10;
	Fri,  4 Dec 2026 18:25:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796408731;
	bh=MogmNtFMpsqjDWAdybe7T31H1D2yBvnk3tGilku0CMM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=NhRqlCBWrIowkP+LAKR3NirWzsAD26/ko0J+O58KwWYbxZbxGvTwscq3ywZHkFaa8
	 AyvwQtztyFNpTrUVPI8dS6LHrvEnIcwHIM1cNwrH1qNVccezB2lJqsJPrD6FGXLSmO
	 y4ywClLRh6ZqwLUKX3seWbf67mONOPL5dKfzFhHgI0X0zSD1dmVB+fsfZ/0FJR/b7i
	 p7QhB7yhqqZHCe7/q+D9kxUEchxwQAGx7qOdXWliFHEDMaMaNHuv3QdMWUslBuKcsF
	 zK/1kmLpxntSG5WgYzToEh5FJ6PhffPWTu7dCdPEARVmJ3HYm29rQXWUyXEcnnjJd3
	 cTh88ca+D1DEg==
Message-ID: <82faa571-f977-4729-abab-a4359838108f@kernel.org>
Date: Fri, 4 Dec 2026 19:25:27 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [TEST] Google's Netdev-CI: missing results
Content-Language: fr
To: Sheena Mohan <sheenamo@google.com>
Cc: Pin-yen Lin <treapking@google.com>, Netdev <netdev@vger.kernel.org>,
 Willem de Bruijn <willemb@google.com>, Jakub Kicinski <kuba@kernel.org>
References: <26fb4276-5615-45fb-9cb9-fa5e872d8e7b@kernel.org>
 <0469d224-3baa-48c2-9d28-ac0d9fa2ec73@kernel.org>
 <CAHwYsirFS4nAuvXQA-eOgqq8n=29tfvvUvuk2QygrbCt0pcz3w@mail.gmail.com>
 <CADWJPTvhKh9twnA3Hs8w5-yA0uq6wnY=eXANf4hT4jjmVOz1Ag@mail.gmail.com>
 <b3795455-a237-48a0-890e-97165d218260@kernel.org>
 <CADWJPTvOQnFreBBRJdhhSX5vdp7pCh7VrVJFrGEDJdC=RpfW8Q@mail.gmail.com>
 <b5c9e1c2-bc02-4b47-bcbd-a660f86410ca@kernel.org>
 <549b8f9a-f175-451f-be60-97ecb8a3d092@kernel.org>
 <CADWJPTta7+wEBxDRzxgyG6gBqvXGLc6n97Yfets5JNjVfZYofw@mail.gmail.com>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <CADWJPTta7+wEBxDRzxgyG6gBqvXGLc6n97Yfets5JNjVfZYofw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Sheena,

On 03/12/2026 23:57, Sheena Mohan wrote:
> On Thu, Dec 3, 2026 at 1:37 AM Matthieu Baerts <matttbe@kernel.org> wrote:
>> FYI, the IDPF runner didn't get any results in 2 of the 3 builds from
>> yesterday. I didn't disable it yet. Was it expected?
> 
> It is not expected. Thanks for keeping it enabled. Those two runs had
> Bare Metal instance setup failures. We have added retry logic for
> these failures now, but we will investigate further to avoid these
> infrastructure failures.

Thank you for having added this retry logic.

> Thanks for confirming the testEthtool test fixes.
> 
>> Are there any other failures not properly reported to NIPA?
> 
> We merged an executor parser change on our side on Nov 30, so in case
> there was any misreporting, new test runs will catch it.

OK, great, that explains it.

> We also
> updated the "# XFAIL" subtests to reflect as "skip" instead of "pass"
> in our published JSON. (example gro-lro-py:
> https://netdev.bots.linux.dev/flakes.html?tn-needle=google-idpf&min-flip=0&br-pfx=net-next-hw&ld-cases=1).
> Please let us know if this looks correct. We are also checking our
> tests to ensure proper reporting is accounted for.

To me, an XFAIL means a test is expected to fail: so "pass" if it fails
and if not, that's an XPASS translated to "fail".

"skip" should be used if a requirement is not met: HW doesn't support
it, a missing tool. If the driver doesn't support it, I guess it is
better to skip than reporting "pass".

>> (About the failure: The failing step is always a ping over a software
>> VLAN interface ("Destination Host Unreachable"). Maybe the network
>> between the VMs drops VLAN-tagged frames? If so, these subtests should
>> probably be skipped or marked as expected failures on gve-nipa, no?)
> 
> To ensure the tests are skipped or marked as expected failures, we may
> need driver or test updates. We will follow up to skip/disable those
> unsupported subtests.

Thanks!

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

